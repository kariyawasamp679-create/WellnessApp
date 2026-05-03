// app_localizations.dart - Translation strings for English and Sinhala
// Access via AppLocalizations.of(context) after LanguageNotifier is in the tree

import 'package:flutter/material.dart';
import '../main.dart'; // LanguageNotifier

class AppLocalizations {
  final bool isSinhala;

  const AppLocalizations({required this.isSinhala});

  /// Retrieve the current localization from the widget tree.
  static AppLocalizations of(BuildContext context) {
    final notifier = LanguageNotifier.of(context);
    return AppLocalizations(isSinhala: notifier?.isSinhala ?? false);
  }

  String _t(String en, String si) => isSinhala ? si : en;

  // ── General ───────────────────────────────────────────────────────────────
  String get appTitle => _t('Wellness App', 'සුවතා යෙදුම');
  String get cancel => _t('Cancel', 'අවලංගු කරන්න');
  String get delete => _t('Delete', 'මකන්න');
  String get logout => _t('Logout', 'පිටවීම');
  String get confirm => _t('Confirm', 'තහවුරු කරන්න');
  String get save => _t('Save', 'සුරකින්න');
  String get close => _t('Close', 'වසන්න');
  String get ok => _t('OK', 'හරි');
  String get yes => _t('Yes', 'ඔව්');
  String get no => _t('No', 'නැහැ');
  String get loading => _t('Loading...', 'පූරණය වෙමින්...');
  String get errorGeneric => _t('Something went wrong', 'යමක් වැරදී ගියා');
  String get switchToSinhala => _t('සිං', 'EN');
  String get languageTooltip => _t('Switch to Sinhala', 'English භාවිතා කරන්න');

  // ── Auth ─────────────────────────────────────────────────────────────────
  String get loginTitle => _t('Wellness App', 'සුවතා යෙදුම');
  String get welcomeBack => _t('Welcome back!', 'නැවත සාදරයෙන් පිළිගනිමු!');
  String get createAccount => _t('Create your account', 'ඔබගේ ගිණුම සාදන්න');
  String get email => _t('Email', 'විද්‍යුත් තැපෑල');
  String get password => _t('Password', 'මුරපදය');
  String get login => _t('Login', 'පිවිසෙන්න');
  String get register => _t('Register', 'ලියාපදිංචි වන්න');
  String get noAccount => _t("Don't have an account?", 'ගිණුමක් නැද්ද?');
  String get haveAccount => _t('Already have an account?', 'දැනටමත් ගිණුමක් තිබේද?');
  String get emailRequired => _t('Please enter your email', 'ඔබගේ විද්‍යුත් තැපෑල ඇතුළත් කරන්න');
  String get emailInvalid => _t('Please enter a valid email', 'වලංගු විද්‍යුත් තැපෑලක් ඇතුළත් කරන්න');
  String get passwordRequired => _t('Please enter your password', 'ඔබගේ මුරපදය ඇතුළත් කරන්න');
  String get passwordTooShort => _t('Password must be at least 6 characters', 'මුරපදය අවම අකුරු 6 ක් විය යුතුය');

  // ── Home ──────────────────────────────────────────────────────────────────
  String get goodMorning => _t('Good Morning', 'සුබ උදෑසනක්');
  String get goodAfternoon => _t('Good Afternoon', 'සුබ දහවලක්');
  String get goodEvening => _t('Good Evening', 'සුබ සන්ධ්‍යාවක්');
  String get howAreYouFeeling => _t('How are you feeling today?', 'ඔබ අද කෙසේ සිටිනවාද?');
  String get quickActions => _t('Quick Actions', 'ඉක්මන් ක්‍රියා');
  String get howAreYouCard => _t('How are you feeling?', 'ඔබ කෙසේ සිටිනවාද?');
  String get tapToLogMood => _t('Tap to log your mood', 'ඔබේ සිතිවිල්ල සටහන් කිරීමට තට්ටු කරන්න');
  String get journal => _t('Journal', 'දිනපොත');
  String get journalSubtitle => _t('Express your thoughts', 'ඔබේ සිතුවිලි ප්‍රකාශ කරන්න');
  String get talkToSerenity => _t('Talk to Serenity', 'සෙරෙනිටි සමඟ කතා කරන්න');
  String get serenitySubtitle => _t('Wellness support', 'සුවතා සහාය');
  String get moodAnalytics => _t('Mood Analytics', 'සිතිවිලි විශ්ලේෂණය');
  String get moodAnalyticsSubtitle => _t('Track your progress', 'ඔබේ ප්‍රගතිය නිරීක්ෂණය කරන්න');
  String get relax => _t('Relax', 'සැහැල්ලු වන්න');
  String get relaxSubtitle => _t('Breathing & sounds', 'හුස්ම ගැනීම සහ ශබ්ද');
  String get dailyTipTitle => _t('Daily Wellness Tip', 'දෛනික සෞඛ්‍ය උපදෙස');
  String get dailyTipText => _t(
    'Take a few minutes to practice deep breathing. Inhale for 4 seconds, hold for 4 seconds, and exhale for 4 seconds. This can help reduce stress and anxiety.',
    'ගැඹුරු හුස්ම ගැනීම පුහුණු කිරීමට විනාඩි කිහිපයක් ගන්න. තත්පර 4ක් ඇතුළට ගන්න, තත්පර 4ක් රඳවා ගන්න, සහ තත්පර 4ක් පිටතට ගන්න. මෙය ආතතිය සහ කාංසාව අඩු කිරීමට උපකාර විය හැකිය.',
  );
  String get tryBreathingExercise => _t('Try Breathing Exercise', 'හුස්ම ගැනීමේ ව්‍යායාම කරන්න');
  String get motivationalQuote => _t(
    '"The greatest glory in living lies not in never falling, but in rising every time we fall."',
    '"ජීවිතයේ ශ්‍රේෂ්ඨතම ජයග්‍රහණය කිසිදා නොවැටීම නොව, වැටෙන සෑම විටකම නැගිටීමයි."',
  );
  String get quoteAuthor => _t('— Nelson Mandela', '— නෙල්සන් මැන්ඩේලා');
  String get needHelp => _t('Need Help?', 'උදවු අවශ්‍යද?');
  String get crisisResources => _t('Access crisis hotlines and resources', 'අර්බුද ඇමතුම් මාර්ග සහ සම්පත් ලබා ගන්න');
  String get logoutConfirmTitle => _t('Logout', 'පිටවීම');
  String get logoutConfirmBody => _t('Are you sure you want to logout?', 'ඔබට ඇත්තටම පිටවීමට අවශ්‍යද?');
  String get switchToLight => _t('Switch to Light Mode', 'දීප්ත මාදිලියට මාරු වන්න');
  String get switchToDark => _t('Switch to Dark Mode', 'අඳුරු මාදිලියට මාරු වන්න');

  // ── Mood emojis ───────────────────────────────────────────────────────────
  String get moodHappy => _t('Happy', 'සතුටු');
  String get moodCalm => _t('Calm', 'සාමකාමී');
  String get moodOkay => _t('Okay', 'හොඳයි');
  String get moodSad => _t('Sad', 'දුක්');
  String get moodAnxious => _t('Anxious', 'කාංසාව');

  // ── Bottom Nav ────────────────────────────────────────────────────────────
  String get navHome => _t('Home', 'මුල් පිටුව');
  String get navJournal => _t('Journal', 'දිනපොත');
  String get navChat => _t('Chat', 'කතාබස');
  String get navMood => _t('Mood', 'හැඟීම');
  String get navRelax => _t('Relax', 'සැහැල්ලු');
  String get navHelp => _t('Help', 'උදවු');

  // ── Chat ─────────────────────────────────────────────────────────────────
  String get chatTitle => _t('Chat with Serenity', 'සෙරෙනිටි සමඟ කතා කරන්න');
  String get chatClearAll => _t('Clear all chats', 'සියලු කතාබස් ඉවත් කරන්න');
  String get chatSerenityAI => _t('Serenity', 'සෙරෙනිටි');
  String get chatCompanion => _t('Your compassionate wellness companion 💙', 'ඔබේ සහකාර සෞඛ්‍ය මිතුරා 💙');
  String get chatYourConversations => _t('Your Conversations', 'ඔබේ සංවාද');
  String get chatNoneYet => _t('No conversations yet', 'තවම සංවාද නොමැත');
  String get chatStartNew => _t('Start a new chat with Serenity!', 'සෙරෙනිටි සමඟ නව සංවාදයක් ආරම්භ කරන්න!');
  String get chatStartNewOffline => _t('Start a new chat — works offline too!', 'නව සංවාදයක් ආරම්භ කරන්න — නොබැඳිව ද ක්‍රියා කරයි!');
  String get chatNewChat => _t('New Chat', 'නව කතාබස');
  String get chatDeleteTitle => _t('Delete Conversation', 'සංවාදය මකන්න');
  String get chatClearAllTitle => _t('Clear All Chats', 'සියලු කතාබස් ඉවත් කරන්න');
  String get chatClearAllBody => _t(
    'Are you sure you want to delete all conversations? This cannot be undone.',
    'ඔබට ඇත්තටම සියලු සංවාද මකා දැමීමට අවශ්‍යද? මෙය 되돌릴 නොහැක.',
  );
  String get chatDeleteAll => _t('Delete All', 'සියල්ල මකන්න');
  String chatDeleteBody(String title) => _t(
    'Are you sure you want to delete "$title"? This cannot be undone.',
    'ඔබට ඇත්තටම "$title" මකා දැමීමට අවශ්‍යද? මෙය ආපසු හැරවිය නොහැක.',
  );

  // ── Journal ───────────────────────────────────────────────────────────────
  String get journalTitle => _t('Journal', 'දිනපොත');
  String get journalNewEntry => _t('New Entry', 'නව සටහන');
  String get journalNoEntries => _t('No journal entries yet', 'තවම දිනපොත් සටහන් නොමැත');
  String get journalStartWriting => _t('Start writing your thoughts', 'ඔබේ සිතුවිලි ලිවීම ආරම්භ කරන්න');
  String get journalWrite => _t('Write in your journal', 'ඔබේ දිනපොතේ ලියන්න');
  String get journalDeleteTitle => _t('Delete Entry', 'සටහන මකන්න');
  String get journalDeleteBody => _t(
    'Are you sure you want to delete this entry?',
    'ඔබට ඇත්තටම මෙම සටහන මකා දැමීමට අවශ්‍යද?',
  );

  // ── Mood screen ───────────────────────────────────────────────────────────
  String get moodTitle => _t('Mood Tracker', 'සිතිවිලි නිරීක්ෂකය');
  String get moodLogToday => _t('Log Mood', 'හැඟීම සටහන් කරන්න');
  String get moodHistory => _t('Mood History', 'සිතිවිලි ඉතිහාසය');
  String get moodInsights => _t('Insights', 'අවබෝධය');
  String get moodNoData => _t('No mood data yet', 'සිතිවිලි දත්ත නොමැත');
  String get moodLogFirst => _t('Log your first mood to see insights', 'අවබෝධය බැලීමට ඔබේ පළමු සිතිවිල්ල සටහන් කරන්න');

  // Mood screen tabs
  String get moodTabTrends => _t('Trends', 'ප්‍රවණතා');
  String get moodTabOverview => _t('Overview', 'දළ විශ්ලේෂණය');
  String get moodTabActivities => _t('Activities', 'ක්‍රියාකාරකම්');

  // Mood trends tab
  String get moodOverTime => _t('Mood Over Time', 'කාලයත් සමඟ හැඟීම');
  String get moodRecentEntries => _t('Recent Entries', 'මෑත සටහන්');
  String get moodTodayLabel => _t("Today's Mood", 'අදේ හැඟීම');
  String get moodNoLogged => _t('No Mood Logged', 'හැඟීමක් සටහන් නැත');
  String get moodChatPrompt => _t(
    'Chat with Serenity or tap "Log Mood" to track your emotions.',
    'සෙරෙනිටි සමඟ කතා කරන්න හෝ ඔබේ හැඟීම නිරීක්ෂණය කිරීමට "හැඟීම සටහන් කරන්න" තට්ටු කරන්න.',
  );
  String get moodTrend => _t('Trend', 'ප්‍රවණතාව');
  String get moodNoDataChart => _t('No mood data yet', 'සිතිවිලි දත්ත නොමැත');
  String get moodNoEntriesPeriod => _t('No mood entries for this period.', 'මෙම කාල සීමාව සඳහා හැඟීම් සටහන් නොමැත.');

  // Mood trend messages
  String get trendImproving => _t('Your mood is improving! Keep it up! 🎉', 'ඔබේ හැඟීම වැඩිදියුණු වෙමින් පවතී! දිගටම කරගෙන යන්න! 🎉');
  String get trendDeclining => _t('Your mood has been dipping. Check the Activities tab for suggestions. 💙', 'ඔබේ හැඟීම පහත වැටෙමින් ඇත. යෝජනා සඳහා ක්‍රියාකාරකම් ටැබය බලන්න. 💙');
  String get trendStable => _t('Your mood has been steady. Consistency is good! 😌', 'ඔබේ හැඟීම ස්ථාවරව ඇත. ස්ථාවරත්වය හොඳයි! 😌');
  String get trendInsufficient => _t('Keep logging your mood to see trends (need at least 3 entries).', 'ප්‍රවණතා බැලීමට ඔබේ හැඟීම් සටහන් කරගෙන යන්න (අවම සටහන් 3 ක් අවශ්‍යයි).');

  // Mood time range
  String get timeRange => _t('Time range', 'කාල සීමාව');
  String get last7Days => _t('Last 7 days', 'පසුගිය දින 7');
  String get last14Days => _t('Last 14 days', 'පසුගිය දින 14');
  String get last30Days => _t('Last 30 days', 'පසුගිය දින 30');
  String get last3Months => _t('Last 3 months', 'පසුගිය මාස 3');
  String lastDays(int days) => _t('Last $days days', 'පසුගිය දින $days');

  // Mood overview tab
  String get moodDistribution => _t('Mood Distribution', 'හැඟීම් බෙදාහැරීම');
  String get emotionBreakdown => _t('Emotion Breakdown', 'හැඟීම් විශ්ලේෂණය');
  String get statEntries => _t('Entries', 'සටහන්');
  String get statPositive => _t('Positive', 'ධනාත්මක');
  String get statLow => _t('Low', 'අඩු');
  String get statAverage => _t('Average', 'සාමාන්‍ය');
  String get noDataAvailable => _t('No data available', 'දත්ත නොමැත');
  String get noEmotionData => _t('No emotion data yet', 'හැඟීම් දත්ත නොමැත');

  // Mood activities tab
  String get suggestedActivities => _t('Suggested Activities', 'යෝජිත ක්‍රියාකාරකම්');
  String get basedOnMood => _t('Based on your recent mood', 'ඔබේ මෑත හැඟීම් අනුව');
  String get moodLogManual => _t('Log Mood', 'හැඟීම සටහන් කරන්න');
  String get moodManualTitle => _t('How are you feeling?', 'ඔබ කෙසේ දැනෙනවාද?');
  String get moodSynced => _t('Synced', 'සමමුහුර්ත කළා');
  String get moodAuto => _t('Auto', 'ස්වයංක්‍රීය');
  String get moodManual => _t('Manual', 'අතින්');

  // ── Relax screen ──────────────────────────────────────────────────────────
  String get relaxTitle => _t('Relax & Breathe', 'සැහැල්ලු වන්න සහ හුස්ම ගන්න');
  String get relaxBreathing => _t('Breathing', 'හුස්ම ගැනීම');
  String get relaxSounds => _t('Sounds', 'ශබ්ද');
  String get relaxStart => _t('Start Breathing', 'හුස්ම ගැනීම ආරම්භ කරන්න');
  String get relaxStop => _t('Stop', 'නතර කරන්න');
  String get relaxPause => _t('Pause', 'විරාමය');
  String get relaxResume => _t('Resume', 'නැවත ආරම්භ කරන්න');

  // Breathing exercise
  String get breathingInfo => _t(
    '4-7-8 Breathing: Inhale 4s, Hold 7s, Exhale 8s. This technique helps reduce anxiety and promote relaxation.',
    '4-7-8 හුස්ම ගැනීම: ඇතුළට 4 තත්., රඳවා 7 තත්., පිටතට 8 තත්. මෙම ක්‍රමය කාංසාව අඩු කර සැහැල්ලු බව ප්‍රවර්ධනය කිරීමට උපකාරී වේ.',
  );
  String get breathePhaseReady => _t('Ready', 'සූදානම්');
  String get breathePhaseInhale => _t('Inhale', 'ආශ්වාස');
  String get breathePhaseHold => _t('Hold', 'රඳවා ගන්න');
  String get breathePhaseExhale => _t('Exhale', 'ප්‍රශ්වාස');
  String cyclesCompleted(int n) => _t('Cycles completed: $n', 'සම්පූර්ණ කළ චක්‍ර: $n');
  String get breathingTipsTitle => _t('Tips for Better Practice', 'වඩා හොඳ පුහුණුවක් සඳහා උපදෙස්');
  String get breathingTip1 => _t('Find a comfortable seated position', 'සුව පහසු ඉඳගත් ස්ථානයක් සොයා ගන්න');
  String get breathingTip2 => _t('Close your eyes or soften your gaze', 'ඔබේ ඇස් වසා ගන්න හෝ ලිහිල් කරගන්න');
  String get breathingTip3 => _t('Breathe through your nose', 'ඔබේ නාසය හරහා හුස්ම ගන්න');
  String get breathingTip4 => _t('Practice for 3-4 cycles to start', 'ආරම්භ කිරීමට චක්‍ර 3-4 ක් පුහුණු කරන්න');

  // Sounds tab
  String get soundsTapInstruction => _t('Tap a sound to play. Tap again to stop.', 'ශබ්දයක් වාදනය කිරීමට තට්ටු කරන්න. නතර කිරීමට නැවත තට්ටු කරන්න.');
  String get soundsNowPlaying => _t('Now Playing', 'දැන් වාදනය වෙමින්');
  String get soundsRelaxation => _t('Relaxation Sounds', 'සැහැල්ලු ශබ්ද');
  String get soundsNote => _t(
    "Add your own audio files to assets/audio/ folder and update pubspec.yaml to include them.",
    "ඔබේම ශ්‍රව්‍ය ගොනු assets/audio/ ෆෝල්ඩරයට එකතු කර pubspec.yaml යාවත්කාලීන කරන්න.",
  );

  // ── Help screen ───────────────────────────────────────────────────────────
  String get helpTitle => _t('Help & Resources', 'උදවු සහ සම්පත්');
  String get helpSriLankanHotlines => _t('Sri Lankan Mental Health Hotlines', 'ශ්‍රී ලාංකික මානසික සෞඛ්‍ය ඇමතුම් මාර්ග');
  String get helpInternational => _t('International Resources', 'ජාත්‍යන්තර සම්පත්');
  String get helpSelfHelp => _t('Self-Help Resources', 'ස්වයං-සහාය සම්පත්');
  String get helpCrisisHotlines => _t('Crisis Hotlines', 'අර්බුද ඇමතුම් මාර්ග');
  String get helpResources => _t('Mental Health Resources', 'මානසික සෞඛ්‍ය සම්පත්');
  String get helpEmergency => _t('Emergency', 'හදිසි');
  String get helpCallNow => _t('Call Now', 'දැන් ඇමතීමට');
  String get helpVisitWebsite => _t('Visit Website', 'වෙබ් අඩවිය වෙත යන්න');
  String get helpINeedHelpNow => _t('I Need Help Now', 'මට දැන් උදවු අවශ්‍යයි');
  String get helpCallSumithrayo => _t('Tap to call Sumithrayo 24/7 helpline', 'සුමිත්‍රායෝ 24/7 ඇමතුම් මාර්ගයට ඇමතීමට තට්ටු කරන්න');
  String get helpCallSumithrayoDialog => _t('Call Sumithrayo?', 'සුමිත්‍රායෝ අමතන්නද?');
  String get helpSumithrayoBody => _t(
    "You are about to call Sumithrayo (011-2682535), Sri Lanka's 24/7 emotional support helpline.\n\nThey are here to listen and help.",
    "ඔබ සුමිත්‍රායෝ (011-2682535) ශ්‍රී ලංකාවේ 24/7 චිත්තීය සහාය ඇමතුම් මාර්ගය අමතන්නට යනවා.\n\nඔවුන් ඔබේ කතා අසා උදවු කිරීමට සිටිති.",
  );
  String get helpDisclaimer => _t(
    "This app provides general wellness support and is not a substitute for professional mental health care. If you are in crisis, please contact emergency services or a crisis hotline immediately.",
    "මෙම යෙදුම සාමාන්‍ය සෞඛ්‍ය සහාය ලබා දෙයි. ව්‍යාවසායික මානසික සෞඛ්‍ය ආරක්ෂාවට ආදේශකයක් නොවේ. අර්බුදයක් හිදී, හදිසි සේවා හෝ ඇමතුම් මාර්ගයක් අමතන්න.",
  );
}
