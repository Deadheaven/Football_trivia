enum QuestionCategory {
  clubs,
  players,
  history,
  rules,
  worldCup,
  miscellaneous,
}

enum Difficulty { easy, medium, hard }

class Question {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final QuestionCategory category;
  final Difficulty difficulty;

  const Question({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    this.category = QuestionCategory.miscellaneous,
    this.difficulty = Difficulty.medium,
  });

  String get correctAnswer => options[correctIndex];
}
