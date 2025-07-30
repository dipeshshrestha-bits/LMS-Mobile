import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lms_mobile/core/static/mock_test_questions.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:lms_mobile/screens/mockTest_Screens/review_screen.dart';
import 'package:provider/provider.dart';

class MockTestScreen extends StatefulWidget {
  const MockTestScreen({super.key});

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  late PageController _pageController;
  bool _isInitialized = false;
  List<int?> selectedAnswer = [];
  int _currentPage = 0;
  // int _currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final quizProvider = Provider.of<QuizProvider>(context, listen: false);
      selectedAnswer = List.filled(quizProvider.questions.length, null);
      _pageController = PageController();
      _isInitialized = true;
    }
  }

  void _autoMoveToNextQuestion(QuizProvider quizProvider) {
  if (_currentPage < quizProvider.questions.length - 1) {
    // Move to next question automatically
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  } else {
    // If it's the last question, show score dialog
    final score = _calculateScore(quizProvider);
    _showScoreDialog(context, score, quizProvider.questions.length);
  }
}

  void _showScoreDialog(BuildContext context, int score, int totalQuestions) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text("Quiz Completed!"),
          content: Text("Your score: $score / $totalQuestions"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (_) => ReviewScreen(selectedAnswers: selectedAnswer),
                  ),
                );
              },
              child: const Text("Review Answers"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog only
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration.zero, () {
      final quizProvider = Provider.of<QuizProvider>(context, listen: false);
     
      quizProvider.startTimer(() {
         _autoMoveToNextQuestion(quizProvider);
      });
    });
  }

  int _calculateScore(QuizProvider quizProvider) {
    int score = 0;
    for (int i = 0; i < selectedAnswer.length; i++) {
      if (selectedAnswer[i] != null &&
          selectedAnswer[i] == quizProvider.questions[i].correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),

      body: Column(
        children: [
          SizedBox(height: 70),
          SizedBox(
            height: 400,
            child: PageView.builder(
              controller: _pageController,
              physics: NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });

                quizProvider.setCurrentIndex(index);
                quizProvider.resetTimer();
                quizProvider.startTimer(() {
                  _autoMoveToNextQuestion(quizProvider);
                  // Navigator.pushReplacement(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (_) => ReviewScreen(selectedAnswers: selectedAnswer),
                  //   ),
                  // );
                });
              },
              itemCount: quizProvider.questions.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Text(
                      "${index + 1}/${quizProvider.questions.length}",
                      // "1/10",
                      style: TextStyle(
                        color: Colors.indigo,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 80,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(width: 1),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Center(
                          child: Text(
                            quizProvider.questions[index].questionText,
                            style: TextStyle(
                              color: Colors.indigo,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),

                    ...List.generate(
                      quizProvider.questions[index].options.length,
                      (optionIndex) {
                        final isSelected = selectedAnswer[index] == optionIndex;
                        final isCorrect =
                            optionIndex ==
                            quizProvider.questions[index].correctAnswerIndex;
                        final hasAnswered = selectedAnswer[index] != null;

                        Color getBorderColor() {
                          if (!hasAnswered) return Colors.grey;
                          if (isSelected && isCorrect) return Colors.green;
                          if (isSelected && !isCorrect) return Colors.red;
                          if (isCorrect) return Colors.green;
                          return Colors.grey;
                        }

                        Color getBackgroundColor() {
                          if (!hasAnswered) return Colors.white;
                          if (isSelected && isCorrect)
                            return Colors.green.withOpacity(0.2);
                          if (isSelected && !isCorrect)
                            return Colors.red.withOpacity(0.2);
                          if (isCorrect) return Colors.green.withOpacity(0.2);
                          return Colors.white;
                        }

                        return InkWell(
                          onTap:
                              hasAnswered
                                  ? null
                                  : () {
                                    setState(() {
                                      selectedAnswer[index] = optionIndex;
                                    });
                                  },

                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 10,
                            ),
                            child: Container(
                              height: 50,
                              width: double.maxFinite,
                              decoration: BoxDecoration(
                                color: getBackgroundColor(),
                                border: Border.all(color: getBorderColor()),
                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: Padding(
                                padding: const EdgeInsets.only(left: 5, top: 5),
                                child: Text(
                                  "${String.fromCharCode(65 + optionIndex)}.${quizProvider.questions[index].options[optionIndex]}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          SizedBox(height: 20),

          Text(
            "Time Left ${quizProvider.timeLeft}s",
            style: TextStyle(color: Colors.red, fontSize: 18),
          ),
          SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: InkWell(
                  onTap: () {
                    if (_pageController.page! > 0) {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Container(
                    height: 40,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.arrow_back, color: Colors.white, size: 20),
                        Text(
                          "Previous",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: InkWell(
                  onTap: () {
                    if (_pageController.page! <
                        quizProvider.questions.length - 1) {
                      if (selectedAnswer[_currentPage] == null) {
                        // Show SnackBar if no answer is selected
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Please select an answer before proceeding.",
                            ),
                            backgroundColor: Colors.red,
                            duration: Duration(seconds: 2),
                          ),
                        );
                      } else {
                        quizProvider.stopTimer();
                        _pageController.nextPage(duration: const Duration(milliseconds:300), curve: Curves.ease);
                      }
                    } else {
                      final score = _calculateScore(quizProvider);
                      _showScoreDialog(
                        context,
                        score,
                        quizProvider.questions.length,
                      );
                      // Future.delayed(const Duration(milliseconds: 300));
                      // Navigator.of(context).push(
                      //   MaterialPageRoute(
                      //     builder:
                      //         (_) =>
                      //             ReviewScreen(selectedAnswers: selectedAnswer),
                      //   ),
                      // );
                    }
                  },
                  child: Container(
                    height: 40,
                    width: 120,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 15),

                        Text(
                          _currentPage == quizProvider.questions.length - 1
                              ? "submit"
                              : "next",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (_currentPage != quizProvider.questions.length - 1)
                          const SizedBox(width: 5),
                        if (_currentPage != quizProvider.questions.length - 1)
                          const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
