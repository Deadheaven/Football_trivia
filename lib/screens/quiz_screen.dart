import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/game_service.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final GameService _game = GameService();
  int? _selectedAnswer;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    _game.startGame();
    _game.addListener(_onGameStateChanged);
  }

  void _onGameStateChanged() {
    if (_game.state == GameState.finished) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            score: _game.score,
            correctCount: _game.correctCount,
            totalQuestions: _game.totalQuestions,
          ),
        ),
      );
    } else {
      setState(() {});
    }
  }

  void _submitAnswer(int index) {
    if (_showResult) return;
    setState(() {
      _selectedAnswer = index;
      _showResult = true;
    });
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        _game.submitAnswer(index);
        setState(() {
          _selectedAnswer = null;
          _showResult = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _game.removeListener(_onGameStateChanged);
    _game.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = _game.currentQuestion;
    if (question == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final progress = (_game.currentIndex + 1) / _game.totalQuestions;

    return Scaffold(
      appBar: AppBar(
        title: Text('Q${_game.currentIndex + 1}/${_game.totalQuestions}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_game.score} pts',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.green.shade100,
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.gold),
            minHeight: 6,
          ),

          // Timer bar
          _TimerBar(seconds: _game.secondsRemaining),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _categoryColor(question.category).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _categoryLabel(question.category),
                      style: TextStyle(
                        color: _categoryColor(question.category),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Question text
                  Text(
                    question.question,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Options
                  ...List.generate(question.options.length, (i) {
                    return _OptionTile(
                      index: i,
                      text: question.options[i],
                      isSelected: _selectedAnswer == i,
                      isCorrect: question.correctIndex == i,
                      showResult: _showResult,
                      onTap: () => _submitAnswer(i),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _categoryColor(QuestionCategory cat) {
    switch (cat) {
      case QuestionCategory.clubs:
        return Colors.blue;
      case QuestionCategory.players:
        return Colors.orange;
      case QuestionCategory.history:
        return Colors.purple;
      case QuestionCategory.rules:
        return Colors.red;
      case QuestionCategory.worldCup:
        return Colors.teal;
      case QuestionCategory.miscellaneous:
        return Colors.grey;
    }
  }

  String _categoryLabel(QuestionCategory cat) {
    switch (cat) {
      case QuestionCategory.clubs:
        return 'Clubs';
      case QuestionCategory.players:
        return 'Players';
      case QuestionCategory.history:
        return 'History';
      case QuestionCategory.rules:
        return 'Rules';
      case QuestionCategory.worldCup:
        return 'World Cup';
      case QuestionCategory.miscellaneous:
        return 'General';
    }
  }
}

class _TimerBar extends StatelessWidget {
  final int seconds;
  const _TimerBar({required this.seconds});

  @override
  Widget build(BuildContext context) {
    final fraction = seconds / 15;
    final color = seconds > 10
        ? Colors.green
        : seconds > 5
            ? Colors.orange
            : Colors.red;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: fraction, end: fraction),
      duration: const Duration(milliseconds: 300),
      builder: (_, value, __) {
        return LinearProgressIndicator(
          value: value,
          backgroundColor: Colors.grey.shade200,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 4,
        );
      },
    );
  }
}

class _OptionTile extends StatelessWidget {
  final int index;
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  const _OptionTile({
    required this.index,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.showResult,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color? bgColor;
    Color borderColor = Colors.grey.shade300;

    if (showResult) {
      if (isCorrect) {
        bgColor = Colors.green.shade50;
        borderColor = Colors.green;
      } else if (isSelected && !isCorrect) {
        bgColor = Colors.red.shade50;
        borderColor = Colors.red;
      }
    } else if (isSelected) {
      bgColor = Colors.blue.shade50;
      borderColor = Colors.blue;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: bgColor ?? Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: showResult ? null : onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: borderColor),
                    color: isSelected
                        ? borderColor.withValues(alpha: 0.2)
                        : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(65 + index),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? borderColor : Colors.grey.shade600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                if (showResult && isCorrect)
                  const Icon(Icons.check_circle, color: Colors.green),
                if (showResult && isSelected && !isCorrect)
                  const Icon(Icons.cancel, color: Colors.red),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
