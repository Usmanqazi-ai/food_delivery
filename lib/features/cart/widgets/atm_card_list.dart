import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/payment_controller.dart';

class PaymentCardList extends StatelessWidget {
  PaymentCardList({
    super.key,
    required this.title,
    required this.img,
    required this.index,
  });

  final String title, img;
  final int index;

  final controller = Get.put(PaymentController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          children: [
            Stack(children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: InkWell(
                  onTap: () {
                    controller.onPressed(index);
                  },
                  child: Container(
                    height: 130,
                    width: 140,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: controller.selectedButton.value == index
                            ? Colors.white
                            : const Color(0xffF0F5FA),
                        border: controller.selectedButton.value == index
                            ? Border.all(color: Colors.orange, width: 2)
                            : Border.all(width: 2, color: Colors.transparent)),
                    padding: const EdgeInsets.all(50),
                    child: Image.asset(img),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Visibility(
                  visible:
                      controller.selectedButton.value == index ? true : false,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.orange,
                        border: Border.all(color: Colors.white, width: 2)),
                    padding: const EdgeInsets.all(7),
                    child: Image.asset("assets/icons/check_icon.png"),
                  ),
                ),
              ),
            ]),
            Text(
              title,
              style: const TextStyle(color: Color(0xff464E57), fontSize: 14),
            ),
          ],
        ));
  }
}
