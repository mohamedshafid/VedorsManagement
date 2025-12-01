import 'package:app/auth/view/login_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pageControllerProvider = Provider((_) => PageController());

final onboardingControllerProvider =
    StateNotifierProvider<OnBoardingController, int>(
  (ref) => OnBoardingController(),
);

class OnBoardingController extends StateNotifier<int> {
  OnBoardingController() : super(0);

  void updatePageIndicator(int index) => state = index;

  void nextPage(BuildContext context, PageController controller) {
    if (state == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginView()),
      );

    } else {
      controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void dotNavigationClick(int index, PageController controller) {
    controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}
