// home_navigation.dart - Main navigation with bottom nav bar
// Contains 6 screens: Home, Journal, Chat, Mood, Relax, Help

import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'home_screen.dart';
import '../journal/journal_screen.dart';
import '../chat/chat_screen.dart';
import '../mood/mood_screen.dart';
import '../relax/relax_screen.dart';
import '../help/help_screen.dart';

class HomeNavigation extends StatefulWidget {
  const HomeNavigation({super.key});

  @override
  State<HomeNavigation> createState() => _HomeNavigationState();
}

class _HomeNavigationState extends State<HomeNavigation> {
  // Current selected tab index
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  // Build screens list as a getter so it can access _navigateToTab
  List<Widget> get _screens => [
    HomeScreen(onNavigate: _navigateToTab),
    const JournalScreen(),
    const ChatScreen(),
    const MoodScreen(),
    const RelaxScreen(),
    const HelpScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      // Display current screen
      body: _screens[_currentIndex],

      // Bottom navigation bar
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _navigateToTab,
        destinations: [
          // Home tab
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          // Journal tab
          NavigationDestination(
            icon: const Icon(Icons.book_outlined),
            selectedIcon: const Icon(Icons.book),
            label: l10n.navJournal,
          ),
          // Chat tab
          NavigationDestination(
            icon: const Icon(Icons.chat_outlined),
            selectedIcon: const Icon(Icons.chat),
            label: l10n.navChat,
          ),
          // Mood tab
          NavigationDestination(
            icon: const Icon(Icons.insert_chart_outlined),
            selectedIcon: const Icon(Icons.insert_chart),
            label: l10n.navMood,
          ),
          // Relax tab
          NavigationDestination(
            icon: const Icon(Icons.spa_outlined),
            selectedIcon: const Icon(Icons.spa),
            label: l10n.navRelax,
          ),
          // Help tab
          NavigationDestination(
            icon: const Icon(Icons.help_outline),
            selectedIcon: const Icon(Icons.help),
            label: l10n.navHelp,
          ),
        ],
      ),
    );
  }
}