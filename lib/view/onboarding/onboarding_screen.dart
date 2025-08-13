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
  int _currentIndex = 0;

  final List<Map<String, String>> _onboardingData = [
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

  Future<void> _completeOnboarding() async {
    await SharedPreferenceServices.setOnboardingSeen(true);
    if (mounted) {
      context.go('/login');
    }
  }

  void _nextPage() async {
    if (!mounted) return;

    if (_controller.page!.round() < _onboardingData.length - 1) {
      await _controller.nextPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
      if (mounted) {
        setState(() {
          _currentIndex = _controller.page!.round();
        });
      }
    } else {
      await _completeOnboarding();
    }
  }

  void _skipToLastPage() async {
    if (!mounted) return;

    await _controller.animateToPage(
      _onboardingData.length - 1,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
    if (mounted) {
      setState(() {
        _currentIndex = _onboardingData.length - 1;
      });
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
      appBar: AppBar(toolbarHeight: 1),
      body: Column(
        children: [
          const SizedBox(height: 144),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              onPageChanged: (index) {
                if (mounted) {
                  setState(() {
                    _currentIndex = index;
                  });
                }
              },
              itemCount: _onboardingData.length,
              itemBuilder: (context, index) {
                final item = _onboardingData[index];
                return Column(
                  children: [
                    Image.asset(
                      item['image']!,
                      height: 350,
                      width: 350,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: 295,
                      child: Column(
                        children: [
                          Text(
                            item['title']!,
                            style: const TextStyle(
                              color: Color(0xff2D2B2E),
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            item['description']!,
                            style: const TextStyle(
                              color: Color(0xff2D2B2E),
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              letterSpacing: -0.3,
                            ),
                            textAlign: TextAlign.center,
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
              _onboardingData.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _currentIndex == index 
                      ? const Color(0xff0E9E74)
                      : Colors.grey[300],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: SizedBox(
              width: 338,
              height: 28,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Skip Button
                  if (_currentIndex < _onboardingData.length - 1)
                    TextButton(
                      onPressed: _skipToLastPage,
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Color(0xff2D2B2E),
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  // Next/Done Button
                  TextButton(
                    onPressed: _nextPage,
                    child: Text(
                      _currentIndex == _onboardingData.length - 1 
                          ? "Get Started" 
                          : "Next",
                      style: const TextStyle(
                        color: Color(0xff0E9E74),
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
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