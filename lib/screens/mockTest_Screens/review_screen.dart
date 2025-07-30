import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:provider/provider.dart';

class ReviewScreen extends StatelessWidget {
  final List<int?> selectedAnswers;

  const ReviewScreen({super.key, required this.selectedAnswers});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Review Answers"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: quizProvider.questions.length,
        itemBuilder: (context, index) {
          final question = quizProvider.questions[index];
          final selected = selectedAnswers[index];
          final correct = question.correctAnswerIndex;

          return Card(
            margin: const EdgeInsets.all(12),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Q${index + 1}: ${question.questionText}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(question.options.length, (optionIndex) {
                    final isCorrect = optionIndex == correct;
                    final isSelected = optionIndex == selected;

                    return Container(
                      margin: const EdgeInsets.only(top: 6),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? Colors.green.withOpacity(0.2)
                            : isSelected
                                ? Colors.red.withOpacity(0.2)
                                : Colors.white,
                        border: Border.all(
                          color: isCorrect
                              ? Colors.green
                              : isSelected
                                  ? Colors.red
                                  : Colors.grey,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${String.fromCharCode(65 + optionIndex)}. ${question.options[optionIndex]}",
                        style: TextStyle(
                          color: isCorrect
                              ? Colors.green
                              : isSelected
                                  ? Colors.red
                                  : Colors.black,
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  if (selected == correct)
                    const Text(
                      "✅ Your answer was correct!",
                      style: TextStyle(color: Colors.green),
                    )
                  else
                    Text(
                      "❌ Your answer: ${selected != null ? String.fromCharCode(65 + selected) : "None"}",
                      style: const TextStyle(color: Colors.red),
                    ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.blue.withOpacity(0.3),
                        width: 1,
                      ),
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
                        const SizedBox(height: 5),
                        Text(
                          question.description,
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}