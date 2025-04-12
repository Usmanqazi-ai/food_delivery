import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/features/cart/screens/track_order_screen.dart';
import 'package:get/get.dart';

class PaymentSuccessFullScreen extends StatelessWidget {
  const PaymentSuccessFullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: const Image(
                    fit: BoxFit.fitHeight,
                    image: AssetImage("assets/images/banner_1.jpg")),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "Congratulations!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              "You successfully maked a payment,enjoy our service!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Color(0xff525C67)),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
        child: UElevatedButton(
            btnTitle: "Track Order",
            onPressed: () => Get.to(TrackOrderScreen())),
      ),
    );
  }
}
