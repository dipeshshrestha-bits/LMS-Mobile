import 'package:flutter/material.dart';
import 'package:lms_mobile/core/static/mock_test_questions.dart';
import 'package:lms_mobile/view/dashboard/curved_dashboard_screen.dart';
import 'package:lms_mobile/view/mock_test_screen/quiz_game_screen.dart';

class ReviewScreen extends StatelessWidget {
  final List<int?> selectedAnswers;
  final int quizIndex;

  const ReviewScreen({
    super.key,
    required this.selectedAnswers,
    required this.quizIndex,
  });

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] != null &&
          selectedAnswers[i] ==
              quizList[quizIndex].questions[i].correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final quiz = quizList[quizIndex];
    final score = _calculateScore();
    final totalQuestions = quiz.questions.length;

    return WillPopScope(
      onWillPop: () async {
        // Navigator.push(context, MaterialPageRoute(builder: (_)=>CurvedDashboardScreen()));
        // Navigator.of(context).popUntil((route) => route.isFirst);
        // Navigator.popUntil(context, (route) => route.settings.name == 'Mock Test');

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => QuizGame()),
          (route) => false, // Remove all previous routes
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.indigo,
          title: Text(
            "Review: ${quiz.quizTitle}",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
          ),
          automaticallyImplyLeading: false,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "Score: $score/$totalQuestions",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: quiz.questions.length,
          itemBuilder: (context, index) {
            final question = quiz.questions[index];
            final selectedAnswer = selectedAnswers[index];
            final isCorrect = selectedAnswer == question.correctAnswerIndex;

            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Question ${index + 1}: ${question.questionText}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(question.options.length, (optionIndex) {
                      final isSelected = selectedAnswer == optionIndex;
                      final isRightAnswer =
                          optionIndex == question.correctAnswerIndex;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color:
                              isRightAnswer
                                  ? Colors.green.withOpacity(0.1)
                                  : isSelected
                                  ? Colors.red.withOpacity(0.1)
                                  : null,
                          border: Border.all(
                            color:
                                isRightAnswer
                                    ? Colors.green
                                    : isSelected
                                    ? Colors.red
                                    : Colors.grey,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(
                              isRightAnswer
                                  ? Icons.check_circle
                                  : isSelected
                                  ? Icons.cancel
                                  : null,
                              color:
                                  isRightAnswer
                                      ? Colors.green
                                      : isSelected
                                      ? Colors.red
                                      : null,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "${String.fromCharCode(65 + optionIndex)}. ${question.options[optionIndex]}",
                                style: TextStyle(
                                  color:
                                      isRightAnswer
                                          ? Colors.green
                                          : isSelected
                                          ? Colors.red
                                          : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Text(
                      isCorrect
                          ? "Correct!"
                          : "Correct answer: ${String.fromCharCode(65 + question.correctAnswerIndex)}",
                      style: TextStyle(
                        color: isCorrect ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
          child: const Icon(Icons.home),
          tooltip: 'Return to Home',
        ),
      ),
    );
  }
}
