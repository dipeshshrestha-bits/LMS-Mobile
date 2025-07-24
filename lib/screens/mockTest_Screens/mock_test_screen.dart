import 'package:flutter/material.dart';
import 'package:lms_mobile/screens/mockTest_Screens/provider/mock_test_provider.dart';
import 'package:provider/provider.dart';

class MockTestScreen extends StatelessWidget {
  const MockTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizProvider = Provider.of<QuizProvider>(context);
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),

      body: Column(
        children: [

          SizedBox(height: 70,),
          SizedBox(
            height: 400,
            child: PageView.builder(
              itemCount: quizProvider.questions.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Text(
                      // "${quizProvider.currentIndex + 1}/${quizProvider.questions.length}",
                      "1/10",style: TextStyle(color: Colors.indigo,fontSize: 18,fontWeight: FontWeight.w400),
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Expanded(
                        child: Container(
                          height: 80,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1
                            ),
                            borderRadius: BorderRadius.circular(15)
                          ),
                        
                          child: Center(child: Text(quizProvider.questions[index].questionText,style: TextStyle(color:Colors.indigo,fontSize: 20,fontWeight: FontWeight.w500),)),
                        ),
                      ),
                    ),

                    SizedBox(height: 15,),

                    Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                      child: Container(
                        height: 50,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1
                          ),
                          borderRadius: BorderRadius.circular(15)
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(top: 10,left: 10),
                          child: Text("A.  ${quizProvider.questions[index].options[0]}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                        ),
                      ),
                    ),

                     Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                      child: Container(
                        height: 50,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1
                          ),
                          borderRadius: BorderRadius.circular(15)
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(top: 10,left: 10),
                          child: Text("B.  ${quizProvider.questions[index].options[1]}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                        ),
                      ),
                    ),


                     Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                      child: Container(
                        height: 50,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1
                          ),
                          borderRadius: BorderRadius.circular(15)
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(top: 10,left: 10),
                          child: Text("C.  ${quizProvider.questions[index].options[2]}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                        ),
                      ),
                    ),


                     Padding(
                      padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                      child: Container(
                        height: 50,
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 1
                          ),
                          borderRadius: BorderRadius.circular(15)
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(top: 10,left: 10),
                          child: Text("D.  ${quizProvider.questions[index].options[3]}",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.w500),),
                        ),
                      ),
                    ),

                   


                   
                  ],
                );
              },
            ),
          ),
           SizedBox(height: 50,),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: InkWell(onTap: () {
                            
                          },
                            child: Container(
                              height: 40,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                 borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.arrow_back,color: Colors.white,size: 20,),
                                  Text("Previous",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),)
                                ],
                              ),
                            ),
                          ),
                        ),


                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: InkWell(
                            onTap: () {
                              
                            },
                            child: Container(
                              height: 40,
                              width: 100,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                 borderRadius: BorderRadius.circular(30)
                              ),
                              child: Row(
                                children: [
                                  SizedBox(width: 10,),
                                  Icon(Icons.arrow_forward,color: Colors.white,size: 20,),
                                  Text("Next",style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w500),)
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    )

        ],
      ),
    );
  }
}
