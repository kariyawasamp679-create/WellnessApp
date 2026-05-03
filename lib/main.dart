// main.dart - Entry point for AI Mental Wellness Companion
// This file initializes Firebase and sets up the app

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Import Firebase options
import 'firebase_options.dart';

// Import services
import 'services/connectivity_service.dart';

// Import screens
import 'screens/auth/login_screen.dart';
import 'screens/home/home_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: ".env");

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize connectivity monitoring & auto-sync
  await ConnectivityService().init();

  runApp(const MyApp());
}

// ── Theme notifier ──────────────────────────────────────────────────────────
// Exposes toggleTheme() and isDark to the entire widget tree via InheritedWidget.
class ThemeNotifier extends InheritedWidget {
  final ThemeMode themeMode;
  final VoidCallback toggleTheme;

  const ThemeNotifier({
    super.key,
    required this.themeMode,
    required this.toggleTheme,
    required super.child,
  });

  bool get isDark => themeMode == ThemeMode.dark;

  static ThemeNotifier? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ThemeNotifier>();
  }

  @override
  bool updateShouldNotify(ThemeNotifier oldWidget) =>
      oldWidget.themeMode != themeMode;
}

// ── Language notifier ────────────────────────────────────────────────────────
// Exposes toggleLanguage() and isSinhala to the entire widget tree.
class LanguageNotifier extends InheritedWidget {
  final bool isSinhala;
  final VoidCallback toggleLanguage;

  const LanguageNotifier({
    super.key,
    required this.isSinhala,
    required this.toggleLanguage,
    required super.child,
  });

  static LanguageNotifier? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<LanguageNotifier>();
  }

  @override
  bool updateShouldNotify(LanguageNotifier oldWidget) =>
      oldWidget.isSinhala != isSinhala;
}

// ── Root widget ──────────────────────────────────────────────────────────────
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _isSinhala = false;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _toggleLanguage() {
    setState(() {
      _isSinhala = !_isSinhala;
    });
  }

  // Shared theme shape helpers
  static CardThemeData _cardTheme() => CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      );

  static ElevatedButtonThemeData _elevatedButtonTheme() =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );

  static InputDecorationTheme _inputTheme() => InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return LanguageNotifier(
      isSinhala: _isSinhala,
      toggleLanguage: _toggleLanguage,
      child: ThemeNotifier(
        themeMode: _themeMode,
        toggleTheme: _toggleTheme,
        child: MaterialApp(
          title: 'Wellness App',
          debugShowCheckedModeBanner: false,
          themeMode: _themeMode,

          // ── Light theme ────────────────────────────────────────────────────
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF4A9B8C),
              brightness: Brightness.light,
            ),
            appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
            cardTheme: _cardTheme(),
            elevatedButtonTheme: _elevatedButtonTheme(),
            inputDecorationTheme: _inputTheme(),
          ),

          // ── Dark theme ─────────────────────────────────────────────────────
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF4A9B8C),
              brightness: Brightness.dark,
            ),
            appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
            cardTheme: _cardTheme(),
            elevatedButtonTheme: _elevatedButtonTheme(),
            inputDecorationTheme: _inputTheme(),
          ),

          home: const AuthWrapper(),
        ),
      ),
    );
  }
}

// AuthWrapper - Decides which screen to show based on auth state
// If user is logged in -> show HomeNavigation
// If user is not logged in -> show LoginScreen
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      // Listen to authentication state changes
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Show loading spinner while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // If user is logged in, show main app
        if (snapshot.hasData) {
          return const HomeNavigation();
        }

        // If user is not logged in, show login screen
        return const LoginScreen();
      },
    );
  }
}
