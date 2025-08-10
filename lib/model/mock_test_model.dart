class QuestionModel {
  final String questionText;
  final List<String> options; // 4 options
  final int correctAnswerIndex; 
  final String description; // index from 0 to 3
  int? selectedAnswerIndex;
  int timeSpent = 0;
  int remainingTime = 15; // user's selected answer, nullable

  QuestionModel({
   
    required this.questionText,
    required this.options,
    required this.correctAnswerIndex,
    required this.description,
    this.selectedAnswerIndex, 
  });
}

class QuizModel {
  final String quizTitle;
  final String image;
  // final String description;
  final List<QuestionModel> questions;

  QuizModel({
    required this.image,
    required this.quizTitle,
    required this.questions,
    // required this.description,
  }) {
    assert(questions.length == 10, 'Each quiz must contain exactly 10 questions');
  }
}
