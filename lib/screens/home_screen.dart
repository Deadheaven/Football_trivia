import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.darkGreen,
              AppTheme.greenPitch,
              Color(0xFF388E3C),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Icon(
                Icons.sports_soccer,
                size: 80,
                color: AppTheme.gold,
              ),
              const SizedBox(height: 16),
              Text(
                'Football Trivia\nDuel',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Test your football knowledge!',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.white.withValues(alpha: 0.8),
                ),
              ),
              const Spacer(flex: 1),
              _MenuButton(
                icon: Icons.play_arrow,
                label: 'Quick Play',
                subtitle: '7 questions, timed',
                onTap: () => _startGame(context),
              ),
              const SizedBox(height: 12),
              _MenuButton(
                icon: Icons.star,
                label: 'Daily Challenge',
                subtitle: 'One shot at glory',
                onTap: () => _startGame(context),
              ),
              const SizedBox(height: 12),
              _MenuButton(
                icon: Icons.leaderboard,
                label: 'Leaderboard',
                subtitle: 'Coming soon',
                onTap: null,
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  void _startGame(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const QuizScreen()),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback? onTap;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Opacity(
        opacity: onTap != null ? 1.0 : 0.5,
        child: Material(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                children: [
                  Icon(icon, color: AppTheme.gold, size: 32),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.white,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppTheme.white.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Icon(
                    Icons.chevron_right,
                    color: AppTheme.white.withValues(alpha: 0.6),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
