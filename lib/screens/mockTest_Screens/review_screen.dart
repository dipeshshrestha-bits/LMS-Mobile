import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/mockTest_Screens/model/mock_test_model.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:provider/provider.dart';

class ReviewScreen extends StatelessWidget {
  final List<int?> selectedAnswers;

  const ReviewScreen({super.key, required this.selectedAnswers, required int quizIndex});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    final score = _calculateScore(quizProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz Review"),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildScoreHeader(score, quizProvider.questions.length),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: quizProvider.questions.length,
              itemBuilder: (context, index) {
                return _buildQuestionReview(
                  context,
                  quizProvider.questions[index],
                  selectedAnswers[index],
                  index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreHeader(int score, int totalQuestions) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(color: Colors.green.withOpacity(0.3), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Your Score:",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green[800],
            ),
          ),
          Text(
            "$score / $totalQuestions",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green[800],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionReview(
    BuildContext context,
    QuestionModel question,
    int? selectedAnswer,
    int questionIndex,
  ) {
    final correctIndex = question.correctAnswerIndex;
    final isCorrect = selectedAnswer == correctIndex;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isCorrect ? Colors.green : Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isCorrect ? Icons.check : Icons.close,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "Question ${questionIndex + 1}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              question.questionText,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(question.options.length, (index) {
              return _buildOptionTile(
                question.options[index],
                index,
                correctIndex,
                selectedAnswer,
              );
            }),
            const SizedBox(height: 16),
            _buildExplanation(question.description),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(
    String option,
    int index,
    int correctIndex,
    int? selectedAnswer,
  ) {
    final isCorrect = index == correctIndex;
    final isSelected = index == selectedAnswer;
    final isWrongSelection = isSelected && !isCorrect;

    Color backgroundColor = Colors.transparent;
    Color borderColor = Colors.grey.shade300;
    IconData? icon;
    Color? iconColor;

    if (isCorrect) {
      backgroundColor = Colors.green.withOpacity(0.1);
      borderColor = Colors.green;
      icon = Icons.check_circle;
      iconColor = Colors.green;
    } else if (isWrongSelection) {
      backgroundColor = Colors.red.withOpacity(0.1);
      borderColor = Colors.red;
      icon = Icons.cancel;
      iconColor = Colors.red;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        leading: Text(
          "${String.fromCharCode(65 + index)}.",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        title: Text(option),
        trailing: icon != null
            ? Icon(icon, color: iconColor, size: 20)
            : null,
      ),
    );
  }

  Widget _buildExplanation(String explanation) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Explanation:",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            explanation,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  int _calculateScore(QuizProvider quizProvider) {
    int score = 0;
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] == quizProvider.questions[i].correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }
}