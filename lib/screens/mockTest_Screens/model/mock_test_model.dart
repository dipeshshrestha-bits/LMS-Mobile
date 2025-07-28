class QuestionModel {
  final String questionText;
  final List<String> options; // 4 options
  final int correctAnswerIndex; // index from 0 to 3
  int? selectedAnswerIndex;
   int timeSpent = 0;
  int remainingTime = 15; // user's selected answer, nullable

  QuestionModel({
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    this.selectedAnswerIndex,
  });
}

class QuizModel {
  final String quizTitle;
  final List<QuestionModel> questions;

  QuizModel({
    required this.quizTitle,
    required this.questions,
  }) {
    assert(questions.length == 10, 'Each quiz must contain exactly 10 questions');
  }
}
