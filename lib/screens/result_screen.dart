import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int correctCount;
  final int totalQuestions;

  const ResultScreen({
    super.key,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    final accuracy = totalQuestions > 0 ? correctCount / totalQuestions : 0.0;
    final grade = _getGrade(accuracy);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              accuracy >= 0.7 ? AppTheme.darkGreen : Colors.red.shade800,
              accuracy >= 0.7 ? const Color(0xFF2E7D32) : Colors.red.shade600,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Icon(
                accuracy >= 0.7 ? Icons.emoji_events : Icons.replay,
                size: 80,
                color: AppTheme.gold,
              ),
              const SizedBox(height: 16),
              Text(
                grade,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.gold,
                ),
              ),
              const SizedBox(height: 24),
              _StatRow(label: 'Score', value: '$score pts'),
              const SizedBox(height: 8),
              _StatRow(label: 'Correct', value: '$correctCount / $totalQuestions'),
              const SizedBox(height: 8),
              _StatRow(
                label: 'Accuracy',
                value: '${(accuracy * 100).toStringAsFixed(0)}%',
              ),
              const Spacer(flex: 1),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Menu'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppTheme.darkGreen,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (_) => false,
                  );
                },
                child: const Text(
                  'Play Again',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  String _getGrade(double accuracy) {
    if (accuracy >= 0.9) return 'Legendary!';
    if (accuracy >= 0.7) return 'Great Job!';
    if (accuracy >= 0.5) return 'Not Bad';
    return 'Keep Trying';
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
