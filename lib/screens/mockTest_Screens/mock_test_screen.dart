import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/mockTest_Screens/model/mock_test_model.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:lms_mobile/screens/mockTest_Screens/review_screen.dart';
import 'package:provider/provider.dart';

class MockTestScreen extends StatefulWidget {
  final int quizIndex;
  const MockTestScreen({super.key, required this.quizIndex});

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  late QuizProvider _quizProvider;
  List<int?> selectedAnswer = [];
  int _currentPage = 0;
  bool _quizStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _quizProvider = Provider.of<QuizProvider>(context, listen: false);
      _quizProvider.setSelectedQuiz(widget.quizIndex, notify: false);
      selectedAnswer = List.filled(_quizProvider.questions.length, null);
    });
  }

  void _startQuiz() {
    setState(() {
      _quizStarted = true;
    });
    _quizProvider.startTimer(() {
      if (mounted) {
        _autoMoveToNextQuestion();
      }
    });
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
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ReviewScreen(
                      selectedAnswers: selectedAnswer,
                      quizIndex: widget.quizIndex,
                    ),
                  ),
                );
              },
              child: const Text("Review Answers"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
  }

  void _autoMoveToNextQuestion() {
    if (_currentPage < _quizProvider.questions.length - 1) {
      setState(() {
        _currentPage++;
      });
      _quizProvider.setCurrentIndex(_currentPage);
      _quizProvider.resetTimer();
      _quizProvider.startTimer(() {
        _autoMoveToNextQuestion();
      });
    } else {
      final score = _calculateScore();
      _showScoreDialog(context, score, _quizProvider.questions.length);
    }
  }

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < selectedAnswer.length; i++) {
      if (selectedAnswer[i] != null &&
          selectedAnswer[i] == _quizProvider.questions[i].correctAnswerIndex) {
        score++;
      }
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    _quizProvider = Provider.of<QuizProvider>(context);
    final currentQuestion = _quizProvider.questions[_currentPage];

    return Scaffold(
      appBar: AppBar(
        title: Text(_quizProvider.allQuizes[widget.quizIndex].quizTitle),
        backgroundColor: Colors.indigo,
      ),
      body: _quizStarted ? _buildQuestionContent(currentQuestion) : _buildStartScreen(),
    );
  }

  Widget _buildStartScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _quizProvider.allQuizes[widget.quizIndex].quizTitle,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Text(
            "${_quizProvider.questions.length} questions | 15 seconds each",
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: _startQuiz,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              backgroundColor: Colors.indigo,
            ),
            child: const Text("Start Quiz", 
                style: TextStyle(fontSize: 18, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionContent(QuestionModel question) {
    return Column(
      children: [
        const SizedBox(height: 20),
        LinearProgressIndicator(
          value: (_currentPage + 1) / _quizProvider.questions.length,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Column(
            children: [
              Text(
                "Question ${_currentPage + 1}/${_quizProvider.questions.length}",
                style: const TextStyle(
                  color: Colors.indigo,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      question.questionText,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              ...List.generate(
                question.options.length,
                (index) => _buildOptionTile(question, index),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Time Left: ${_quizProvider.timeLeft}s",
          style: const TextStyle(color: Colors.red, fontSize: 18),
        ),
        const SizedBox(height: 30),
        _buildNavigationButtons(),
      ],
    );
  }

  Widget _buildOptionTile(QuestionModel question, int optionIndex) {
    final isSelected = selectedAnswer[_currentPage] == optionIndex;
    final isCorrect = optionIndex == question.correctAnswerIndex;
    final hasAnswered = selectedAnswer[_currentPage] != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: InkWell(
        onTap: hasAnswered
            ? null
            : () {
                setState(() {
                  selectedAnswer[_currentPage] = optionIndex;
                });
              },
        child: Container(
          decoration: BoxDecoration(
            color: _getOptionBackgroundColor(isSelected, isCorrect, hasAnswered),
            border: Border.all(
              color: _getOptionBorderColor(isSelected, isCorrect, hasAnswered),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Text(
                "${String.fromCharCode(65 + optionIndex)}.",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  question.options[optionIndex],
                  style: const TextStyle(fontSize: 16),
                ),
              ),
              if (hasAnswered)
                Icon(
                  isSelected
                      ? (isCorrect ? Icons.check_circle : Icons.cancel)
                      : (isCorrect ? Icons.check_circle : null),
                  color: isSelected
                      ? (isCorrect ? Colors.green : Colors.red)
                      : (isCorrect ? Colors.green : null),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getOptionBackgroundColor(bool isSelected, bool isCorrect, bool hasAnswered) {
    if (!hasAnswered) return Colors.white;
    if (isSelected && isCorrect) return Colors.green.withOpacity(0.1);
    if (isSelected && !isCorrect) return Colors.red.withOpacity(0.1);
    if (isCorrect) return Colors.green.withOpacity(0.1);
    return Colors.white;
  }

  Color _getOptionBorderColor(bool isSelected, bool isCorrect, bool hasAnswered) {
    if (!hasAnswered) return Colors.grey;
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return Colors.red;
    if (isCorrect) return Colors.green;
    return Colors.grey;
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: _currentPage > 0
                ? () {
                    _quizProvider.stopTimer();
                    setState(() {
                      _currentPage--;
                    });
                    _quizProvider.setCurrentIndex(_currentPage);
                    _quizProvider.resetTimer();
                    _quizProvider.startTimer( () {
                      _autoMoveToNextQuestion();
                    });
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.arrow_back, color: Colors.white),
                SizedBox(width: 8),
                Text("Previous", style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_currentPage < _quizProvider.questions.length - 1) {
                if (selectedAnswer[_currentPage] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please select an answer before proceeding."),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  _quizProvider.stopTimer();
                  setState(() {
                    _currentPage++;
                  });
                  _quizProvider.setCurrentIndex(_currentPage);
                  _quizProvider.resetTimer();
                  _quizProvider.startTimer(() {
                    _autoMoveToNextQuestion();
                  });
                }
              } else {
                final score = _calculateScore();
                _showScoreDialog(context, score, _quizProvider.questions.length);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _currentPage == _quizProvider.questions.length - 1
                      ? "Submit"
                      : "Next",
                  style: const TextStyle(color: Colors.white),
                ),
                if (_currentPage != _quizProvider.questions.length - 1)
                  const SizedBox(width: 8),
                if (_currentPage != _quizProvider.questions.length - 1)
                  const Icon(Icons.arrow_forward, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}