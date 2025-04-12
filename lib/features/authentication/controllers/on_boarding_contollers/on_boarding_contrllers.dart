import 'package:flutter/material.dart';
import 'package:food_delivery/commen/services/shared_preferences.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/sign_in_screen.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  static OnBoardingController get instance => Get.find();
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;
  late bool seen = false;

  void updatePageIndicator(index) {
    currentPageIndex.value = index;
  }

  void dotClicked(index) {
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  void skipPage() {
    currentPageIndex.value = 3;
    pageController.jumpToPage(3);
  }

  void elevatedButtonClicked() {
    if (currentPageIndex.value == 3) {
      seen = !seen;
      Get.offAll(() => SignInScreen());
      USharedPreferencesServices.isUserSeen(seen);
    } else {
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  titleChange() {
    String title;
    if (currentPageIndex.value == 3) {
      return title = 'Get Started';
    } else {
      return title = "Next";
    }
  }

  visibilityBtn() {
    bool value;
    if (currentPageIndex.value == 3) {
      return value = false;
    } else {
      return value = true;
    }
  }
}
