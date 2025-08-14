import 'package:flutter/material.dart';
import 'package:lms_mobile/view/dashboard/dashboard.dart';
import 'package:lms_mobile/model/mock_model/mock_test_model.dart';
import 'package:lms_mobile/repository/mock_test_respostory.dart';
import 'package:lms_mobile/view/mock_test_screen/review_screen.dart';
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

  Future<bool> _onBackPressed() async {
    if (!_quizStarted) {
      return true;
    }

    final shouldExit =
        await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder:
              (context) => AlertDialog(
                title: const Text('Exit Quiz?'),
                content: const Text(
                  'Are you sure you want to exit the quiz? Your progress will be lost.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Exit'),
                  ),
                ],
              ),
        ) ??
        false;

    if (shouldExit) {
      _quizProvider.stopTimer();
      _quizProvider.resetQuiz();
    }

    return shouldExit;
  }

  void _startQuiz() {
    setState(() {
      _quizStarted = true;
    });
    _quizProvider.startTimer(_onTimeEnd);
  }

  void _onTimeEnd() {
    if (mounted) {
      _quizProvider.completeQuiz();
      final score = _calculateScore();
      _showScoreDialog(context, score, _quizProvider.questions.length);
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
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (_) => ReviewScreen(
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
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text("Close"),
            ),
          ],
        );
      },
    );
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

    return WillPopScope(
      onWillPop: () async {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CurvedDashboardScreen()),
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _quizProvider.allQuizes[widget.quizIndex].quizTitle,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w400),
          ),
          backgroundColor: Colors.indigo,
          automaticallyImplyLeading: !_quizStarted,
          actions: [
            if (_quizStarted)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    "Time Left: ${(_quizProvider.timeLeft ~/ 60).toString().padLeft(2, '0')}:"
                    "${(_quizProvider.timeLeft % 60).toString().padLeft(2, '0')}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        body:
            _quizStarted
                ? _buildQuestionContent(currentQuestion)
                : _buildStartScreen(),
      ),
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
            "${_quizProvider.questions.length} questions | 5 minutes total",
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: _startQuiz,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              backgroundColor: Colors.indigo,
            ),
            child: const Text(
              "Start Quiz",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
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
        onTap: () {
          setState(() {
            selectedAnswer[_currentPage] = optionIndex;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.indigo.withOpacity(0.1) : Colors.white,
            border: Border.all(
              color: isSelected ? Colors.indigo : Colors.grey,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Text(
                "${String.fromCharCode(65 + optionIndex)}.",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isSelected ? Colors.indigo : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  question.options[optionIndex],
                  style: TextStyle(
                    fontSize: 16,
                    color: isSelected ? Colors.indigo : null,
                  ),
                ),
              ),
              if (isSelected) const Icon(Icons.check, color: Colors.indigo),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 150, left: 30, right: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed:
                _currentPage > 0
                    ? () {
                      setState(() {
                        _currentPage--;
                      });
                      _quizProvider.setCurrentIndex(_currentPage);
                    }
                    : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
            child: const Text(
              "Previous",
              style: TextStyle(color: Colors.white),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (_currentPage < _quizProvider.questions.length - 1) {
                if (selectedAnswer[_currentPage] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Please select an answer before proceeding.",
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  setState(() {
                    _currentPage++;
                  });
                  _quizProvider.setCurrentIndex(_currentPage);
                }
              } else {
                if (selectedAnswer[_currentPage] == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Please select an answer to complete the quiz.",
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  _quizProvider.completeQuiz();
                  final score = _calculateScore();
                  _showScoreDialog(
                    context,
                    score,
                    _quizProvider.questions.length,
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
            child: Text(
              _currentPage == _quizProvider.questions.length - 1
                  ? "Submit Quiz"
                  : "Next",
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
