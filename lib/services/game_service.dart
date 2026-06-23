import 'dart:math';
import 'dart:async';
import 'package:flutter/foundation.dart';

import '../models/question.dart';
import '../data/questions.dart';

enum GameMode { practice, daily, versus }

enum GameState { idle, playing, paused, finished }

class GameService extends ChangeNotifier {
  final GameMode mode;
  final int questionsPerMatch;

  GameState _state = GameState.idle;
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  int _correctCount = 0;
  int _wrongCount = 0;
  Timer? _timer;
  int _secondsRemaining = 15;
  int? _lastAnswerIndex;

  GameService({
    this.mode = GameMode.practice,
    this.questionsPerMatch = 7,
  });

  GameState get state => _state;
  List<Question> get questions => List.unmodifiable(_questions);
  int get currentIndex => _currentIndex;
  Question? get currentQuestion =>
      _currentIndex < _questions.length ? _questions[_currentIndex] : null;
  int get score => _score;
  int get correctCount => _correctCount;
  int get wrongCount => _wrongCount;
  int get secondsRemaining => _secondsRemaining;
  int? get lastAnswerIndex => _lastAnswerIndex;
  int get totalQuestions => _questions.length;
  double get accuracy =>
      totalQuestions > 0 ? _correctCount / totalQuestions : 0;

  final Random _random = Random();

  void startGame({List<Question>? customQuestions}) {
    if (customQuestions != null) {
      _questions = List.from(customQuestions)..shuffle(_random);
    } else {
      _questions = List.from(questionBank)..shuffle(_random);
    }
    if (_questions.length > questionsPerMatch) {
      _questions = _questions.sublist(0, questionsPerMatch);
    }
    _currentIndex = 0;
    _score = 0;
    _correctCount = 0;
    _wrongCount = 0;
    _lastAnswerIndex = null;
    _state = GameState.playing;
    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsRemaining = 15;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsRemaining > 0) {
        _secondsRemaining--;
        notifyListeners();
      } else {
        _timeUp();
      }
    });
    notifyListeners();
  }

  void _timeUp() {
    _wrongCount++;
    _lastAnswerIndex = -1;
    _nextQuestion();
  }

  bool submitAnswer(int answerIndex) {
    if (_state != GameState.playing || currentQuestion == null) return false;
    _timer?.cancel();
    _lastAnswerIndex = answerIndex;
    if (answerIndex == currentQuestion!.correctIndex) {
      final timeBonus = (_secondsRemaining * 10);
      _score += (100 + timeBonus);
      _correctCount++;
    } else {
      _wrongCount++;
    }
    _nextQuestion();
    return true;
  }

  void _nextQuestion() {
    _currentIndex++;
    if (_currentIndex >= _questions.length) {
      _state = GameState.finished;
      _timer?.cancel();
    } else {
      _startTimer();
    }
    notifyListeners();
  }

  void skipQuestion() {
    if (_state != GameState.playing) return;
    _timer?.cancel();
    _wrongCount++;
    _lastAnswerIndex = -1;
    _nextQuestion();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
