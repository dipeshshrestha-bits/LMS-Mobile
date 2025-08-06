import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lms_mobile/core/static/mock_test_questions.dart';
import 'package:lms_mobile/screens/mockTest_Screens/model/mock_test_model.dart';

class QuizProvider extends ChangeNotifier {
  int _currentIndex =0;
   Timer? _timer;
  int _timeLeft = 15;
  int _selectedQuizIndex = 0;
  List<QuizModel> allQuizes = quizList;

  int get timeLeft => _timeLeft;
  int get currentIndex => _currentIndex;
  int get selectedQuizIndex =>  _selectedQuizIndex;

  QuizModel get currentQuiz => allQuizes[_selectedQuizIndex];
  List<QuestionModel>  get questions => currentQuiz.questions; 
  QuestionModel get currentQuestion =>  questions[_currentIndex];

  int get totalQuestions => questions.length;

   void setSelectedQuiz(int index, {required bool notify}) {
    _selectedQuizIndex = index;
    _currentIndex =0;
    _timeLeft =15;
    _timer?.cancel();
   
    for (var question in currentQuiz.questions) {
    question.selectedAnswerIndex = null;
  }
  }
  
 

  void selectAnswer(int selectIndex){
    currentQuestion.selectedAnswerIndex = selectIndex;
    notifyListeners();
  }

  void nextQuestion (){
    if (_currentIndex < questions.length - 1){
      _currentIndex ++;
      notifyListeners();

    }
    
  }

  // int calculateAnswer (){
  //   int score = 0;
  //   for (var q in questions){
  //     if (q.selectedAnswerIndex == q.correctAnswerIndex){
  //       score ++;
  //     }
  //   }
  //   return score;

  // }

  int calculateScore() {
    return questions.where((q) => q.selectedAnswerIndex == q.correctAnswerIndex).length;
  }

  // void startTimer(VoidCallback onQuizend, {required Null Function() onEnd}){
  //   _timer?.cancel(); 
  //   _timeLeft =15;

  //   _timer = Timer.periodic(const Duration(seconds:1),(Timer){
  //      if (_timeLeft > 0) {
  //       _timeLeft--;
  //       notifyListeners();
  //     } else {
  //       Timer.cancel();
  //       onQuizend();
  //     }
     
  //   });
  

// }


 void startTimer(VoidCallback onTimeEnd) {
    _timer?.cancel();
    _timeLeft = 15;
    notifyListeners();
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 0) {
        _timeLeft--;
        notifyListeners();
      } else {
        timer.cancel();
        onTimeEnd();
      }
    });
  }
  void stopTimer() {
  _timer?.cancel();
}

void resetTimer() {
  _timeLeft = 15;
  notifyListeners();
  }

  void setCurrentIndex(int index) {
  _currentIndex = index;
  notifyListeners();
}

 void resetQuiz() {
    _currentIndex = 0;
    _timeLeft = 15;
    _timer?.cancel();
    
    // Clear all selected answers
    for (var quiz in allQuizes) {
      for (var question in quiz.questions) {
        question.selectedAnswerIndex = null;
      }
    }
    
    notifyListeners();
  }

   

@override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

}