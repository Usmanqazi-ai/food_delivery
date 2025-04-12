import 'package:flutter/material.dart';
import 'package:food_delivery/features/authentication/controllers/on_boarding_contollers/on_boarding_contrllers.dart';
import 'package:food_delivery/features/authentication/screens/on_boarding_screens/widgets/on_boardinges_pages.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../Commen/widgets/elevated_button.dart';

class OnBoardingScreens extends StatefulWidget {
  const OnBoardingScreens({super.key});

  @override
  State<OnBoardingScreens> createState() => _OnBoardingScreensState();
}

class _OnBoardingScreensState extends State<OnBoardingScreens> {
  @override
  @override
  Widget build(BuildContext context) {
    bool seen = false;
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.updatePageIndicator,
                children: const [
                  OnBoardingPages(
                      title: 'All your favorites',
                      subtitle:
                          'Get all your loved foods in one once place,you just place the orer we do the rest',
                      img: 'assets/images/on_boarding_img_1.png'),
                  OnBoardingPages(
                      title: 'Order from choosen chef',
                      subtitle:
                          'Get all your loved foods in one once place,you just place the orer we do the rest',
                      img: 'assets/images/on_boarding_img_1.png'),
                  OnBoardingPages(
                      title: 'Free delivery offers',
                      subtitle:
                          'Get all your loved foods in one once place,you just place the orer we do the rest',
                      img: 'assets/images/on_boarding_img_1.png'),
                  OnBoardingPages(
                      title: 'Free delivery offers',
                      subtitle:
                          'Get all your loved foods in one once place,you just place the orer we do the rest',
                      img: 'assets/images/on_boarding_img_1.png'),
                ],
              ),
            ),
            SmoothPageIndicator(
                effect: const ExpandingDotsEffect(
                  activeDotColor: Colors.orange,
                  dotHeight: 8,
                  dotWidth: 8,
                ),
                controller: controller.pageController,
                onDotClicked: controller.dotClicked,
                count: 4),
            const SizedBox(
              height: 70,
            ),
            Obx(
              () => UElevatedButton(
                btnTitle: controller.titleChange(),
                onPressed: controller.elevatedButtonClicked,
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.visibilityBtn(),
                child: TextButton(
                    onPressed: controller.skipPage,
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: Color.fromRGBO(100, 105, 130, 1)),
                    )),
              ),
            ),
            Obx(
              () => Visibility(
                  visible: !controller.visibilityBtn(),
                  child: const SizedBox(
                    height: 48,
                  )),
            )
          ],
        ),
      ),
    );
  }
}
