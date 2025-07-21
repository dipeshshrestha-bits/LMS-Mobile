import 'package:flutter/material.dart';
import 'package:lms_mobile/view/auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int index = 0;

  List<Map> Data = [
    {
      'image': "assets/books.png",
      'title': "Your Adventure in",
      'subtitle': "Learning Loksewa",
      'description':
          "We are thrilled to join you in our community of LokSewa enthusiasts ",
    },

    {
      'image': "assets/career.png",
      'title': "Customize Your",
      'subtitle': "Career Path",
      'description':
          "Just Determine what you want to achieve and set milestone",
    },

    {
      'image': "assets/liveclasses.png",
      'title': "Join Our Live",
      'subtitle': "Classes and Webminars",
      'description':
          "We offer live classes and webminars hosted by experienced instructors",
    },
  ];
  void nextPage() {
    if (_controller.page!.round() < Data.length - 1) {
      // setState(() {
      //   index++;
      // });
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    }
  }

  void skipToLastPage() {
    _controller.animateToPage(
      Data.length - 1,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // void previousPage() {
  //   if (index > 0) {
  //     setState(() {
  //       index--;
  //     });
  //   }  // Do nothing if already on the first screen

  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: Data.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    SizedBox(height: 150),
                    Padding(
                      padding: const EdgeInsets.only(right: 20, left: 20),
                      child: Image.asset(
                        Data[index]['image'],
                        height: 300,
                        width: 200,
                      ),
                    ),
                    SizedBox(height: 0),
                    Text(
                      Data[index]['title'],
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 25,
                        height: 1,
                      ),
                    ),
                    Text(
                      Data[index]['subtitle'],
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w400,
                        fontSize: 25,
                        height: 1,
                      ),
                    ),
                    SizedBox(height: 60),
                    Padding(
                      padding: const EdgeInsets.only(right: 8, left: 8),
                      child: Text(
                        Data[index]['description'],
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15,bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // CircleAvatar(
                //   radius: 20,
                //   child: IconButton(onPressed:previousPage , icon: Icon(Icons.arrow_back)),
                // ),
                InkWell(
                  onTap: () {
                skipToLastPage();
                  },
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),

                //  CircleAvatar(
                //   radius: 20,
                //   child:IconButton(onPressed:nextPage , icon: Icon(Icons.arrow_forward)),
                // )
                InkWell(
                  onTap: nextPage,
                  child: Row(
                    children: [
                      Text(
                        "Next",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.blue),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
