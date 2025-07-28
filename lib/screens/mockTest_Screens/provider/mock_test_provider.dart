import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lms_mobile/core/static/mock_test_questions.dart';
import 'package:lms_mobile/screens/mockTest_Screens/model/mock_test_model.dart';

class QuizProvider extends ChangeNotifier {
  int _currentIndex =0;
   Timer? _timer;
  int _timeLeft = 15;

  int get timeLeft => _timeLeft;

  int get currentIndex => _currentIndex;
  List<QuestionModel>  get questions => quiz.questions; 
  QuestionModel get currentQuestion =>  questions[_currentIndex];
  
 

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

  int calculateAnswer (){
    int score = 0;
    for (var q in questions){
      if (q.selectedAnswerIndex == q.correctAnswerIndex){
        score ++;
      }
    }
    return score;

  }

  void startTimer(VoidCallback onQuizend){
    _timer?.cancel(); 
    _timeLeft =15;

    _timer = Timer.periodic(Duration(seconds:1),(Timer){
      _timeLeft--;
      notifyListeners();

      if (_timeLeft == 0){
        Timer.cancel();
       if (_currentIndex < questions.length -1 ){
        _currentIndex ++;
        _timeLeft = 15;
        notifyListeners();
        startTimer(onQuizend);
       }
       else{
        onQuizend();
       }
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

}