import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/mockTest_Screens/mock_test_screen.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:provider/provider.dart';

class QuizGame extends StatelessWidget {
  const QuizGame({super.key});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "Quiz Game",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.only(left : 5, right: 5, top: 8),
              itemCount: quizProvider.allQuizes.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    quizProvider.resetQuiz();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MockTestScreen(quizIndex: index),
                      ),
                    );
                  },
                  child: Container(
                    height: 70,
                    width: double.maxFinite,
                    decoration: BoxDecoration(
                      border: Border.all(width: 0.25, color: Colors.white),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black,
                          offset: Offset(1, 1),
                          blurRadius: 3,
                        )
                      ]
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SizedBox(width: 15),
                                CircleAvatar(
                                  radius: 25,
                                  backgroundImage: AssetImage(
                                    quizProvider.allQuizes[index].image,
                                  ),
                                  // child: Image.asset(quizProvider.allQuizes[index].image),
                                ),
                                SizedBox(width: 15),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      quizProvider.allQuizes[index].quizTitle,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "${quizProvider.allQuizes[index].questions.length} Questions",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 25),
                              child: Icon(
                                size: 30,
                                Icons.chevron_right,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 8)
            ),
          ),
        ],
      ),
    );
  }
}
