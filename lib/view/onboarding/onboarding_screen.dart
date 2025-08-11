import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';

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
      'image': "assets/onboard1.png",
      'title': "Generate Endpoint",
      'description':
          "Create your unique webhook URL instantly for any service or application.",
    },

    {
      'image': "assets/onboard2.png",
      'title': "Configure Service",
      'description':
          "Add the generated URL to your service's webhook settings and configure events.",
    },

    {
      'image': "assets/onboard3.png",
      'title': "Receive & Process",
      'description':
          "Get real-time notifications and process webhook data through our dashboard.",
    },
  ];

  get sharedpreference => null;

  void nextPage() async {
    if (!mounted) return; // <-- check if widget is still mounted

    if (_controller.page!.round() < Data.length - 1) {
      _controller.nextPage(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
      if (!mounted) return; // double-check after async calls
      setState(() {
        index += 1;
      });
    } else {
      await SharedPreferenceServices.setOnboardingSeen();

      if (!mounted) return;
      context.push('/login');
    }
  }

  void skipToLastPage() {
    if (!mounted) return;

    _controller.animateToPage(
      Data.length - 1,
      duration: Duration(milliseconds: 200),
      curve: Curves.bounceInOut,
    );
    if (!mounted) return;
    setState(() {
      index = Data.length - 1;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 1),

      body: Column(
        children: [
          SizedBox(height: 144),
          Expanded(
            child: PageView.builder(
              // physics: BouncingScrollPhysics(),
              onPageChanged: (i) {
                setState(() {
                  index = i;
                });
              },
              controller: _controller,
              itemCount: Data.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Image.asset(Data[index]['image'], height: 350, width: 350),
                    SizedBox(height: 24),
                    Container(
                      height: 105,
                      width: 295,
                      child: Column(
                        children: [
                          Text(
                            Data[index]['title'],
                            style: TextStyle(
                              color: Color(0xff2D2B2E),
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            Data[index]['description'],
                            style: TextStyle(
                              color: Color(0xff2D2B2E),
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              Data.length,
              (dotIndex) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == dotIndex ? Colors.green : Colors.grey[300],
                ),
              ),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: Container(
              height: 28,
              width: 338,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      skipToLastPage();
                    },
                    child: SizedBox(
                      height: 28,
                      width: 111,
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          color: Color(0xff2D2B2E),
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: nextPage,
                    child: SizedBox(
                      height: 28,
                      width: 111,
                      child: Center(
                        child: Text(
                          "Next",
                          style: TextStyle(
                            color: Color(0xff0E9E74),
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
