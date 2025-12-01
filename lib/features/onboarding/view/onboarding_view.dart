import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../controller/onboarding_controller.dart';
import '../widgets/onboarding_page.dart';

class OnBoardingView extends ConsumerWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPageIndex = ref.watch(onboardingControllerProvider);
    final pageController = ref.read(pageControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: "assets/images/onboarding1.png",
                title: "Find Trusted Vendors",
                description:
                    "Discover verified vendors tailored to your business needs.",
              ),
              OnBoardingPage(
                image: "assets/images/onboarding2.png",
                title: "Fast Vendor Selection",
                description:
                    "Compare services, pricing, and choose the best match.",
              ),
              OnBoardingPage(
                image: "assets/images/onboarding3.png",
                title: "Secure Business Deals",
                description:
                    "Smooth, reliable, and transparent vendor agreements.",
              ),
            ],
          ),

          // Smooth Indicator
          Positioned(
            bottom: 150,
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: pageController,
                count: 3,
                effect: const ExpandingDotsEffect(
                  dotColor: Colors.grey,
                  activeDotColor: Color(0xFF1970b5),
                  dotHeight: 10,
                  dotWidth: 10,
                ),
              ),
            ),
          ),

          // Next / Get Started Button
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: currentPageIndex == 2 ? 1.1 : 1.0,
                child: ElevatedButton(
                  onPressed: () => controller.nextPage(context, pageController),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1970b5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 100, vertical: 12),
                  ),
                  child: Text(
                    currentPageIndex == 2 ? "Get Started" : "Next",
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
