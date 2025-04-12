import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/sign_in_screen.dart';
import 'package:food_delivery/features/home/screens/home_screen.dart';
import 'package:get/get.dart';

import '../../../commen/services/shared_preferences.dart';
import '../screens/on_boarding_screens/on_boarding_screens.dart';

class SplashController {
  final auth = FirebaseAuth.instance;
  var user;
  Future<void> isLogin() async {
    bool hasSeenOnboarding = await USharedPreferencesServices.isUserSeenValue();
    print("HASSEeenOnboarding : $hasSeenOnboarding");
    user = auth.currentUser;
    if (user != null) {
      Timer(Duration(seconds: 2), () => Get.offAll(() => HomeScreen()));
    } else {
      if (hasSeenOnboarding) {
        Timer(
          Duration(seconds: 2),
          () => Get.offAll(() => SignInScreen()),
        );
      } else {
        Timer(
            Duration(seconds: 2), () => Get.offAll(() => OnBoardingScreens()));
      }
    }
  }
}
