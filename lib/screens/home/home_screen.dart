// home_screen.dart - Main home screen with overview
// Shows welcome message and quick actions

import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../main.dart'; // ThemeNotifier, LanguageNotifier
import '../../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  final Function(int)? onNavigate;

  const HomeScreen({super.key, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final userEmail = authService.currentUser?.email ?? 'User';
    final username = userEmail.split('@').first;
    final colorScheme = Theme.of(context).colorScheme;
    final hour = DateTime.now().hour;
    final l10n = AppLocalizations.of(context);

    String greeting;
    IconData greetingIcon;
    if (hour < 12) {
      greeting = l10n.goodMorning;
      greetingIcon = Icons.wb_sunny;
    } else if (hour < 17) {
      greeting = l10n.goodAfternoon;
      greetingIcon = Icons.wb_sunny_outlined;
    } else {
      greeting = l10n.goodEvening;
      greetingIcon = Icons.nights_stay;
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with gradient
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primary,
                      colorScheme.secondary,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Icon(greetingIcon, color: Colors.white70, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              greeting,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Hello, $username! 👋',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.howAreYouFeeling,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              // ── Language toggle ───────────────────────────────────────────
              Builder(
                builder: (ctx) {
                  final langNotifier = LanguageNotifier.of(ctx);
                  final isSinhala = langNotifier?.isSinhala ?? false;
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: TextButton(
                      key: ValueKey(isSinhala),
                      onPressed: () => langNotifier?.toggleLanguage(),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white54, width: 1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          isSinhala ? 'EN' : 'සිං',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              // ── Dark / Light mode toggle ──────────────────────────────
              Builder(
                builder: (ctx) {
                  final notifier = ThemeNotifier.of(ctx);
                  final isDark = notifier?.isDark ?? false;
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        RotationTransition(
                          turns: animation,
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        ),
                    child: IconButton(
                      key: ValueKey(isDark),
                      icon: Icon(
                        isDark ? Icons.light_mode : Icons.dark_mode,
                        color: Colors.white,
                      ),
                      tooltip: isDark ? l10n.switchToLight : l10n.switchToDark,
                      onPressed: () => notifier?.toggleTheme(),
                    ),
                  );
                },
              ),
              // ── Logout ───────────────────────────────────────────────
              IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                tooltip: l10n.logout,
                onPressed: () => _showLogoutDialog(context, authService, l10n),
              ),
            ],
          ),

          // Body content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick mood check card
                  _buildMoodCheckCard(context, colorScheme, l10n),
                  const SizedBox(height: 24),

                  // Quick Actions
                  Text(
                    l10n.quickActions,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),

                  // Grid of action cards
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.1,
                    children: [
                      _buildModernActionCard(
                        context,
                        icon: Icons.auto_stories,
                        title: l10n.journal,
                        subtitle: l10n.journalSubtitle,
                        gradient: const [Color(0xFF667EEA), Color(0xFF764BA2)],
                        onTap: () => onNavigate?.call(1),
                      ),
                      _buildModernActionCard(
                        context,
                        icon: Icons.psychology,
                        title: l10n.talkToSerenity,
                        subtitle: l10n.serenitySubtitle,
                        gradient: const [Color(0xFF11998E), Color(0xFF38EF7D)],
                        onTap: () => onNavigate?.call(2),
                      ),
                      _buildModernActionCard(
                        context,
                        icon: Icons.insights,
                        title: l10n.moodAnalytics,
                        subtitle: l10n.moodAnalyticsSubtitle,
                        gradient: const [Color(0xFFF093FB), Color(0xFFF5576C)],
                        onTap: () => onNavigate?.call(3),
                      ),
                      _buildModernActionCard(
                        context,
                        icon: Icons.self_improvement,
                        title: l10n.relax,
                        subtitle: l10n.relaxSubtitle,
                        gradient: const [Color(0xFF4FACFE), Color(0xFF00F2FE)],
                        onTap: () => onNavigate?.call(4),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Daily tip card
                  _buildDailyTipCard(context, colorScheme, l10n),
                  const SizedBox(height: 24),

                  // Motivational quote
                  _buildQuoteCard(context, colorScheme, l10n),
                  const SizedBox(height: 24),

                  // Help banner
                  _buildHelpBanner(context, colorScheme, l10n),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodCheckCard(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer,
            colorScheme.secondaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.favorite, color: colorScheme.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.howAreYouCard,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      l10n.tapToLogMood,
                      style: TextStyle(
                        color: colorScheme.onSurface.withValues(alpha: 0.7),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMoodEmoji(context, '😊', l10n.moodHappy, () => onNavigate?.call(3)),
              _buildMoodEmoji(context, '😌', l10n.moodCalm, () => onNavigate?.call(3)),
              _buildMoodEmoji(context, '😐', l10n.moodOkay, () => onNavigate?.call(3)),
              _buildMoodEmoji(context, '😔', l10n.moodSad, () => onNavigate?.call(3)),
              _buildMoodEmoji(context, '😰', l10n.moodAnxious, () => onNavigate?.call(3)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodEmoji(BuildContext context, String emoji, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 28)),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildModernActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradient,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white, size: 28),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDailyTipCard(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.lightbulb, color: Colors.amber, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.dailyTipTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            l10n.dailyTipText,
            style: TextStyle(
              color: colorScheme.onSurface.withValues(alpha: 0.8),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => onNavigate?.call(4),
            icon: const Icon(Icons.play_circle_outline),
            label: Text(l10n.tryBreathingExercise),
          ),
        ],
      ),
    );
  }

  Widget _buildQuoteCard(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.tertiaryContainer,
            colorScheme.secondaryContainer,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            Icons.format_quote,
            size: 36,
            color: colorScheme.primary.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.motivationalQuote,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontStyle: FontStyle.italic,
                  height: 1.6,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.quoteAuthor,
            style: TextStyle(
              color: colorScheme.onSurface.withValues(alpha: 0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpBanner(BuildContext context, ColorScheme colorScheme, AppLocalizations l10n) {
    return GestureDetector(
      onTap: () => onNavigate?.call(5),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.support_agent, color: Colors.red.shade700),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.needHelp,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  Text(
                    l10n.crisisResources,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.red.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.red.shade400),
          ],
        ),
      ),
    );
  }

  Future<void> _showLogoutDialog(BuildContext context, AuthService authService, AppLocalizations l10n) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      await authService.logout();
    }
  }
}