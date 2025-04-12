
import 'package:flutter/material.dart';
import 'package:food_delivery/features/authentication/controllers/splash_controller.dart';
import 'package:get/get.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

final SplashController controller = Get.put(SplashController());

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child:
            Image.asset(height: 60, width: 60, "assets/logos/splash_logo.png"),
      ),
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    controller.isLogin();
    super.initState();
  }
}
