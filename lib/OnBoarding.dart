import 'package:app/screens/home/view/home_page.dart';
import 'package:app/main.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ModernOnboarding extends StatefulWidget {
  const ModernOnboarding({super.key});

  @override
  State<ModernOnboarding> createState() => _ModernOnboardingState();
}

class _ModernOnboardingState extends State<ModernOnboarding> {
  final PageController _controller = PageController();
  int index = 0;

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/onboarding1.png",
      "title": "Find Trusted Vendors",
      "description":
          "Browse verified vendors easily and get exactly what your business needs."
    },
    {
      "image": "assets/images/onboarding2.png",
      "title": "Fast Selection Process",
      "description":
          "Compare services, pricing, and ratings in just a few taps."
    },
    {
      "image": "assets/images/onboarding3.png",
      "title": "Seamless & Secure Deals",
      "description":
          "Connect, negotiate, and close deals with full transparency."
    },
  ];

  void next() {
    if (index < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MyHomePage(title: "Vendorsa"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1970b5),
              Color(0xFF0e3d6d),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => index = i),
                  itemCount: pages.length,
                  itemBuilder: (context, i) {
                    return Column(
                      children: [
                        // Top Curved Container
                        Expanded(
                          flex: 6,
                          child: ClipPath(
                            clipper: CurvedClipper(),
                            child: Container(
                              color: Colors.white,
                              padding: const EdgeInsets.all(25),
                              child: Center(
                                child: Image.asset(
                                  pages[i]["image"]!,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Glass look card
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            padding: const EdgeInsets.all(25),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Colors.white30,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              children: [
                                Text(
                                  pages[i]["title"]!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  pages[i]["description"]!,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 16,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 40),
                      ],
                    );
                  },
                ),
              ),

              // Indicator
              SmoothPageIndicator(
                controller: _controller,
                count: 3,
                effect: const ExpandingDotsEffect(
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                  dotHeight: 10,
                  dotWidth: 10,
                ),
              ),
              const SizedBox(height: 25),

              // Next Button
              GestureDetector(
                onTap: next,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 14),
                  decoration: BoxDecoration(
                    color: index == 2 ? Colors.white : Colors.white70,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    index == 2 ? "Get Started" : "Next",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color:
                          index == 2 ? const Color(0xff1970b5) : Colors.black87,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom curved top shape
class CurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 70);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 70);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
