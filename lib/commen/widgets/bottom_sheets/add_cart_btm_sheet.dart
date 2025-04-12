import 'package:flutter/material.dart';
import 'package:food_delivery/commen/controllers/botoom_sheet_controller.dart';
import 'package:get/get.dart';

import '../elevated_button.dart';

class UAddCartBtmSheet extends StatelessWidget {
  const UAddCartBtmSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomSheetController());
    return Obx(
      () => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                const Text(
                  "\$25",
                  style: TextStyle(fontSize: 25),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.black),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        InkWell(
                            onTap: controller.onIncrement,
                            child: Container(
                              height: 30,
                              width: 30,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.white.withOpacity(0.5)),
                              child: Image.asset("assets/icons/plus_icon.png"),
                            )),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: Text(
                            controller.addCart.value.toString(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        InkWell(
                            onTap: controller.onDecrement,
                            child: Container(
                              height: 30,
                              width: 30,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.white.withOpacity(0.5)),
                              child: Image.asset("assets/icons/minus_icon.png"),
                            ))
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
            child: UElevatedButton(btnTitle: "Add to cart", onPressed: () {}),
          )
        ],
      ),
    );
  }
}
