import 'package:flutter/material.dart';
import 'package:food_delivery/features/authentication/controllers/social_button_controller.dart';
import 'package:get/get.dart';

class SocialButtons extends StatelessWidget {
  const SocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    SocialButtonController controller = Get.put(SocialButtonController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          decoration: BoxDecoration(
              color: Color(0xff395998),
              border: Border.all(
                color: Color(0xff395998),
              ),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {},
              icon: const Image(
                  width: 20,
                  height: 20,
                  image: AssetImage('assets/images/fb_logo.png'))),
        ),
        Container(
          decoration: BoxDecoration(
              color: Colors.white54,
              border: Border.all(
                color: Colors.grey,
              ),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {
                controller.signInWithGoogle();
              },
              icon: const Image(
                  width: 20,
                  height: 20,
                  image: AssetImage('assets/icons/google_icon.png'))),
        ),
        Container(
          decoration: BoxDecoration(
              color: Color(0xff169CE8),
              border: Border.all(
                color: Color(0xff169CE8),
              ),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {},
              icon: const Image(
                  width: 20,
                  height: 20,
                  image: AssetImage('assets/images/twitter_icon.png'))),
        ),
        Container(
          decoration: BoxDecoration(
              color: Color(0xff1B1F2F),
              border: Border.all(
                color: Color(0xff1B1F2F),
              ),
              borderRadius: BorderRadius.circular(100)),
          child: IconButton(
              onPressed: () {},
              icon: const Image(
                  width: 20,
                  height: 20,
                  image: AssetImage('assets/images/apple_icon.png'))),
        ),
      ],
    );
  }
}
