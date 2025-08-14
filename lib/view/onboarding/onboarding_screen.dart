import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lms_mobile/core/services/shared_preference_services.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  final List<Map<String, String>> _onboardingData = [
    {
      'image': "assets/onboarding/onboards.png",
      'title': """A Wide Selection of Classes 
in One App""",
      'description': """Choose programs that match your learning 
style all in one place.""",
    },
    {
      'image': "assets/onboarding/onboards1.png",
      'title': """Learn Anytime, Anywhere, and 
on Your Schedule""",
      'description': """Save time by having all your classroom
tools in one app.""",
    },
    {
      'image': "assets/onboarding/onboards.png",
      'title': """Empower Your Learning Experience 
and Achieve More""",
      'description': """Get class updates and stay connected with 
your mentors.""",
    },
  ];

  Future<void> _completeOnboarding() async {
    await SharedPreferenceServices.setOnboardingSeen(true);
    if (mounted) {
      context.go('/started');
    }
  }

  void _nextPage() async {
    if (_currentIndex < _onboardingData.length - 1) {
      await _controller.animateToPage(
        _currentIndex + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      await _completeOnboarding();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, elevation: 0),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  final item = _onboardingData[index];
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        Stack(
                          children: [

                            Container(
                              height: 400,
                              width: double.maxFinite,
                              // color: Color(0xff1E3A8A)
                              color: Color(0xff283593),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 40,top: 60),
                              child: Container(
                                width: 300,
                                height: 300,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF16276B), 
                                ),
                              ),
                            ),
                            SizedBox(height: 20,),

                            Padding(
                              padding: const EdgeInsets.only(left: 10,top: 20),
                              child: Container(
                                width: 350,
                                child: Image.asset(
                                  item['image']!,
                                  fit: BoxFit.contain,
                                  
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 35),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              Text(
                                item['title']!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                item['description']!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: const Color(
                                    0xff6B7280,
                                  ).withOpacity(0.8),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _onboardingData.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentIndex == index ? 24 : 10,
                    height: 10,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color:
                          _currentIndex == index
                              ? const Color(0xff16276B)
                              : Colors.grey[300],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1E3A8A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: _nextPage,
                  child: Text(
                    _currentIndex == _onboardingData.length - 1
                        ? "Next"
                        : "Skip",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
