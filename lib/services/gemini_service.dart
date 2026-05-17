// gemini_service.dart - Handles communication with Google Gemini AI
// Provides emotional support chatbot functionality

import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  // Get API key from environment variables
  static String get _apiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  
  static const String _model = 'gemini-2.5-flash';
  static String get _baseUrl =>
      'https://generativelanguage.googleapis.com/v1beta/models/$_model:generateContent';

  // Compact system prompt — saves tokens on every request
  static const String _systemPrompt = '''
You are Serenity, a compassionate AI wellness companion. Be warm, empathetic, non-judgmental.
Rules: Acknowledge feelings first. Validate emotions. Ask open-ended questions. Suggest coping strategies when appropriate. Keep responses concise (2-3 short paragraphs). Use emoji sparingly.
If someone mentions self-harm, share: 988 Suicide & Crisis Lifeline (call/text 988).
You are NOT a therapist. End with an invitation to keep talking.
''';

  // Send message to Gemini and get response
  static Future<String> sendMessage(
    String userMessage,
    List<Map<String, String>> conversationHistory,
  ) async {
    debugPrint('=== GEMINI SERVICE START ===');
    debugPrint('Gemini: User message: "$userMessage"');
    debugPrint('Gemini: History length: ${conversationHistory.length}');

    // Retry up to 2 times for rate limit errors
    for (int attempt = 0; attempt < 3; attempt++) {
      try {
        // Build contents array with conversation history
        List<Map<String, dynamic>> contents = [];

        // Add conversation history (last 10 messages to save tokens)
        final historyToSend = conversationHistory.length > 10
            ? conversationHistory.sublist(conversationHistory.length - 10)
            : conversationHistory;

        for (var msg in historyToSend) {
          contents.add({
            'role': msg['role'] == 'user' ? 'user' : 'model',
            'parts': [
              {'text': msg['text']}
            ],
          });
        }

        // Add current user message
        contents.add({
          'role': 'user',
          'parts': [
            {'text': userMessage}
          ],
        });

        // Build request body — disable thinking for faster responses
        final requestBody = {
          'system_instruction': {
            'parts': [
              {'text': _systemPrompt}
            ]
          },
          'contents': contents,
          'generationConfig': {
            'temperature': 0.85,
            'topP': 0.95,
            'maxOutputTokens': 512,
            // Disable thinking to get faster responses
            'thinkingConfig': {
              'thinkingBudget': 0,
            },
          },
          'safetySettings': [
            {
              'category': 'HARM_CATEGORY_HARASSMENT',
              'threshold': 'BLOCK_ONLY_HIGH',
            },
            {
              'category': 'HARM_CATEGORY_HATE_SPEECH',
              'threshold': 'BLOCK_ONLY_HIGH',
            },
            {
              'category': 'HARM_CATEGORY_SEXUALLY_EXPLICIT',
              'threshold': 'BLOCK_ONLY_HIGH',
            },
            {
              'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
              'threshold': 'BLOCK_ONLY_HIGH',
            },
          ],
        };

        debugPrint('Gemini: Attempt ${attempt + 1}, sending ${contents.length} content items');
        debugPrint('Gemini: Roles: ${contents.map((c) => c['role']).toList()}');

        final jsonBody = jsonEncode(requestBody);
        debugPrint('Gemini: Request size: ${jsonBody.length} chars');

        final url = '$_baseUrl?key=$_apiKey';
        debugPrint('Gemini: POST to ${'$_baseUrl?key=***'}');

        // Make API request with 60s timeout (thinking models need more time)
        final response = await http
            .post(
              Uri.parse(url),
              headers: {'Content-Type': 'application/json'},
              body: jsonBody,
            )
            .timeout(const Duration(seconds: 60));

        debugPrint('Gemini: Response status: ${response.statusCode}');
        final bodyPreview = response.body.length > 300
            ? response.body.substring(0, 300)
            : response.body;
        debugPrint('Gemini: Response preview: $bodyPreview');

        // Handle rate limiting — wait and retry
        if (response.statusCode == 429) {
          debugPrint('Gemini: RATE LIMITED (429), attempt $attempt');
          if (attempt < 2) {
            await Future.delayed(Duration(seconds: 5 * (attempt + 1)));
            continue;
          }
          throw Exception('The service is busy. Please try again in a moment.');
        }

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);

          // Check if prompt was blocked
          final promptFeedback = data['promptFeedback'];
          if (promptFeedback != null) {
            final blockReason = promptFeedback['blockReason'];
            if (blockReason != null) {
              debugPrint('Gemini: Prompt BLOCKED: $blockReason');
              return "I'm here for you. Let's try a different approach — what's on your mind? 💙";
            }
          }

          final candidates = data['candidates'] as List?;
          debugPrint('Gemini: Candidates: ${candidates?.length ?? 0}');

          if (candidates != null && candidates.isNotEmpty) {
            final candidate = candidates[0];
            final finishReason = candidate['finishReason'] as String?;
            debugPrint('Gemini: Finish reason: $finishReason');

            if (finishReason == 'SAFETY') {
              return "I want to support you, but I need to be careful with my response. Could you tell me more? 💙";
            }

            final content = candidate['content'];
            final parts = content?['parts'] as List?;
            debugPrint('Gemini: Parts: ${parts?.length ?? 0}');

            if (parts != null && parts.isNotEmpty) {
              // Find the text part (skip thought parts from thinking models)
              for (var part in parts) {
                if (part is Map && part.containsKey('text') && !part.containsKey('thought')) {
                  final text = part['text'] as String?;
                  if (text != null && text.trim().isNotEmpty) {
                    debugPrint('Gemini: SUCCESS - response length: ${text.length}');
                    return text;
                  }
                }
              }
              // Fallback: just take the last part's text
              final lastText = parts.last['text'] as String?;
              if (lastText != null && lastText.trim().isNotEmpty) {
                debugPrint('Gemini: SUCCESS (fallback) - response length: ${lastText.length}');
                return lastText;
              }
            }
          }

          debugPrint('Gemini: No valid response found in body');
          return "I'm here for you. Could you share that again? 💙";
        } else {
          debugPrint('Gemini: ERROR ${response.statusCode}: ${response.body}');
          try {
            final errorBody = jsonDecode(response.body);
            final errorMessage = errorBody['error']?['message'] ?? 'Unknown error';
            throw Exception('AI service error: $errorMessage');
          } catch (e) {
            if (e.toString().contains('AI service error')) rethrow;
            throw Exception('AI service error: HTTP ${response.statusCode}');
          }
        }
      } on TimeoutException {
        debugPrint('Gemini: TIMEOUT on attempt ${attempt + 1}');
        if (attempt == 2) {
          throw Exception('Response took too long. Please try again.');
        }
      } catch (e) {
        debugPrint('Gemini: ERROR on attempt ${attempt + 1}: $e');
        debugPrint('Gemini: Error type: ${e.runtimeType}');
        if (attempt == 2 || e.toString().contains('AI service error')) {
          if (e.toString().contains('AI service error') ||
              e.toString().contains('busy') ||
              e.toString().contains('too long')) {
            rethrow;
          }
          throw Exception(
            'Unable to connect. Please check your internet and try again.',
          );
        }
        await Future.delayed(Duration(seconds: 3 * (attempt + 1)));
      }
    }
    throw Exception('Unable to get a response. Please try again.');
  }

  // Generate title locally — no API call needed, saves quota
  static Future<String> generateTitle(String firstMessage) async {
    final words = firstMessage.trim().split(RegExp(r'\s+'));
    if (words.length <= 5) {
      return firstMessage.trim();
    }
    return '${words.take(5).join(' ')}...';
  }

  // ==================== AI MOOD ANALYSIS ====================

  /// Analyse the emotional state of a user message using Gemini.
  ///
  /// [userMessage] — the message to analyse.
  /// [recentHistory] — last few messages for context (role: 'user'/'model', text: '...').
  ///
  /// Returns a [MoodAnalysisResult] parsed from Gemini's structured JSON response.
  /// Throws on network/parse failure — caller should fall back to keyword analysis.
  static Future<MoodAnalysisResult> analyzeMood(
    String userMessage,
    List<Map<String, String>> recentHistory,
  ) async {
    // Build a compact conversation context snippet (last 4 turns max)
    final contextWindow = recentHistory.length > 4
        ? recentHistory.sublist(recentHistory.length - 4)
        : recentHistory;

    final contextStr = contextWindow
        .map((m) => '[${m['role'] == 'user' ? 'User' : 'Serenity'}]: ${m['text']}')
        .join('\n');

    final prompt = '''
You are a clinical-grade mood analyser embedded in a mental wellness app for users who may write in informal, broken, or non-native English.
Your job is to detect the UNDERLYING emotional state of the USER message below — what they FEEL, not what keywords they used.

${contextStr.isNotEmpty ? 'Recent conversation context:\n$contextStr\n' : ''}
User message to analyse: "$userMessage"

Analysis rules (apply ALL of them):
1. NEGATION: "not happy", "cant happy", "can't be happy", "no happy", "never calm" → the OPPOSITE emotion.
2. INABILITY/FRUSTRATION: "cant [positive word]", "cant feel [positive word]", "so [problem] i cant [positive]" → stressed/sad, NOT the positive word.
3. SARCASM: "oh great, another bad day", "wonderful, everything went wrong" → stressed/sad.
4. NON-NATIVE ENGLISH: Users may drop articles, use wrong grammar. Focus on MEANING not grammar. "hard exams so i cant happy" means "exams are hard and I can't be happy" → stressed/sad.
5. CONTEXT WEIGHT: Give 40% weight to the conversation context when the current message is ambiguous.
6. NEUTRAL: Only return neutral if the message is genuinely factual small-talk with zero emotional content (e.g. "what time is it", "tell me a joke").
7. EMOTIONS MAP: Include ALL detected emotions, weights summing to ~1.0.
8. NOTE: One sentence explaining your reasoning.

Valid mood labels: excellent, happy, calm, hopeful, grateful, neutral, stressed, anxious, sad, angry, distressed.
Score scale: 1 = crisis/distressed, 5 = neutral, 10 = joyful/excellent.

Return ONLY a valid JSON object. No markdown, no prose, no text outside the JSON.

Examples:
- "im sad" → {"score":2,"mood":"sad","emotions":{"sad":1.0},"note":"Direct expression of sadness."}
- "lot of exam stress" → {"score":3,"mood":"stressed","emotions":{"stressed":0.8,"anxious":0.2},"note":"User explicitly states exam-related stress."}
- "hard exams so i cant happy" → {"score":3,"mood":"stressed","emotions":{"stressed":0.6,"sad":0.4},"note":"User cannot feel happy due to exam difficulty — negation of happiness indicates sadness/stress."}
- "oh great another mess" → {"score":3,"mood":"stressed","emotions":{"stressed":0.7,"angry":0.3},"note":"Sarcastic use of 'great' signals frustration, not happiness."}
- "feeling really grateful today" → {"score":9,"mood":"grateful","emotions":{"grateful":1.0},"note":"Explicit expression of gratitude."}
''';


    final requestBody = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt}
          ],
        }
      ],
      'generationConfig': {
        'temperature': 0.2,   // Low temperature for deterministic, structured output
        'topP': 0.8,
        'maxOutputTokens': 256,
        'thinkingConfig': {
          'thinkingBudget': 0, // Disable thinking for speed
        },
      },
    };

    debugPrint('MoodAI: Sending mood-analysis request for "${userMessage.length > 60 ? '${userMessage.substring(0, 60)}…' : userMessage}"');

    final url = '$_baseUrl?key=$_apiKey';
    final response = await http
        .post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(requestBody),
        )
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('MoodAI: HTTP ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    final candidates = data['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw Exception('MoodAI: No candidates in response');
    }

    final parts = candidates[0]['content']?['parts'] as List?;
    if (parts == null || parts.isEmpty) {
      throw Exception('MoodAI: No parts in candidate');
    }

    // Extract text, stripping any markdown code fences Gemini might add
    String rawText = '';
    for (var part in parts) {
      if (part is Map && part.containsKey('text') && !part.containsKey('thought')) {
        rawText = (part['text'] as String).trim();
        break;
      }
    }

    // Strip ```json ... ``` wrappers if present
    rawText = rawText
        .replaceAll(RegExp(r'^```json\s*', multiLine: false), '')
        .replaceAll(RegExp(r'^```\s*', multiLine: false), '')
        .replaceAll(RegExp(r'\s*```$', multiLine: false), '')
        .trim();

    debugPrint('MoodAI: Raw JSON → $rawText');

    final json = jsonDecode(rawText) as Map<String, dynamic>;

    final score = (json['score'] as num).toInt().clamp(1, 10);
    final mood = json['mood'] as String? ?? 'neutral';
    final note = json['note'] as String? ?? '';

    Map<String, double> emotions = {};
    final rawEmotions = json['emotions'];
    if (rawEmotions is Map) {
      for (var entry in rawEmotions.entries) {
        emotions[entry.key.toString()] = (entry.value as num).toDouble();
      }
    }

    debugPrint('MoodAI: Result → mood=$mood score=$score note=$note');

    return MoodAnalysisResult(score: score, mood: mood, emotions: emotions, note: note);
  }
}

// ==================== MOOD ANALYSIS RESULT ====================

/// Structured result returned by both AI and keyword mood analysers.
class MoodAnalysisResult {
  final int score;
  final String mood;
  final Map<String, double> emotions;
  /// Human-readable reasoning note (AI only; empty for keyword fallback)
  final String note;

  const MoodAnalysisResult({
    required this.score,
    required this.mood,
    required this.emotions,
    this.note = '',
  });
}
