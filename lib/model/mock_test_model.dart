class QuestionModel {
  final String questionText;
  final List<String> options; 
  final int correctAnswerIndex; 
  final String description; 
  int? selectedAnswerIndex;
  int timeSpent = 0;
  int remainingTime = 15; 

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
  final List<QuestionModel> questions;

  QuizModel({
    required this.image,
    required this.quizTitle,
    required this.questions,
  }) {
    assert(questions.length == 10, 'Each quiz must contain exactly 10 questions');
  }
}
