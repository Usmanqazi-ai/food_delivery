import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/commen/widgets/text_filleds/text_fileds.dart';
import 'package:food_delivery/features/cart/controllers/cart_screen_controller.dart';
import 'package:food_delivery/features/cart/screens/payment_screen.dart';
import 'package:get/get.dart';


class CartScreen extends StatelessWidget {
  CartScreen({super.key});
  final controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                UCustomAppBar(
                  backGroundColor: Colors.black,
                  showBackArrow: true,
                  title: const Text(
                    "Cart",
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                  backIcon: 'assets/icons/back_icon_white.png',
                  leadingIconBgColor: Colors.white.withOpacity(0.2),
                  leadingIcon: "leadingIcon",
                  actions: [
                    TextButton(
                        onPressed: controller.onClickBtn,
                        child: const Text(
                          "EDIT ITEMS",
                          style: TextStyle(
                              color: Colors.orange,
                              decorationColor: Colors.orange,
                              decoration: TextDecoration.underline),
                        ))
                  ],
                ),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 24.0, right: 24, bottom: 20),
                  child: Container(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 136,
                          height: 117,
                          child: const ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            child: Image(
                                fit: BoxFit.fitHeight,
                                image:
                                    AssetImage("assets/images/banner_1.jpg")),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Pizza Calzone\nEuropean",
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 18),
                                  ),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  Obx(
                                    () => Visibility(
                                      visible: controller.isVisible.value,
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(100),
                                        ),
                                        child: Image.asset(
                                            "assets/icons/close_white.png"),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              const Text(
                                "64\$",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 6,
                              ),
                              Obx(
                                () => Row(
                                  children: [
                                    const Text(
                                      "14\"",
                                      style: TextStyle(
                                          color: Color(0x66ffffff),
                                          fontSize: 18),
                                    ),
                                    const SizedBox(
                                      width: 80,
                                    ),
                                    InkWell(
                                      onTap: controller.onDecrement,
                                      child: Container(
                                        height: 20,
                                        width: 20,
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color:
                                                Colors.white.withOpacity(0.5)),
                                        child: Image.asset(
                                            "assets/icons/minus_icon.png"),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12.0),
                                      child: Text(
                                        controller.addCart.value.toString(),
                                        style: const TextStyle(
                                            color: Colors.white, fontSize: 16),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: controller.onIncrement,
                                      child: Container(
                                        height: 20,
                                        width: 20,
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(100),
                                            color:
                                                Colors.white.withOpacity(0.5)),
                                        child: Image.asset(
                                            "assets/icons/plus_icon.png"),
                                      ),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  const Text(
                    "Delivery Address",
                    style: TextStyle(fontSize: 14, color: Color(0xffA0A5BA)),
                  ),
                  const Spacer(),
                  TextButton(
                      onPressed: () {},
                      child: const Text(
                        "EDIT",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.orange,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.orange),
                      ))
                ],
              ),
            ),
             Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: UTextFilled(hint: "2118 Thornridge Cir. Syracuse"),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30),
              child: Row(
                children: [
                  const Text(
                    "TOTAL :",
                    style: TextStyle(fontSize: 14, color: Color(0xffA0A5BA)),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    "\$96",
                    style: TextStyle(
                      fontSize: 30,
                    ),
                  ),
                  Spacer(),
                  TextButton.icon(
                      onPressed: () {},
                      iconAlignment: IconAlignment.end,
                      icon: Image.asset("assets/icons/text_btn_next_icon.png"),
                      label: const Text(
                        "Breakdown",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.orange,
                        ),
                      ))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 24.0, right: 24, bottom: 50),
              child: UElevatedButton(
                  btnTitle: "PLACE ORDER",
                  onPressed: () => Get.to(PaymentScreen())),
            )
          ],
        ),
      ),
    );
  }
}
