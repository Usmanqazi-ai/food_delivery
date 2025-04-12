import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/cart/controllers/payment_controller.dart';
import 'package:food_delivery/features/cart/screens/add_card_screen.dart';
import 'package:food_delivery/features/cart/screens/payment_sucessfull_screen.dart';
import 'package:get/get.dart';
import '../../../Commen/widgets/elevated_button.dart';
import '../widgets/atm_card_list.dart';

class PaymentScreen extends StatelessWidget {
  PaymentScreen({super.key});

  final controller = Get.put(PaymentController());
  bool visibilityCard = false;
  bool visibilityNoCard = true;
  final receivedValue = "".obs;
  List<dynamic> cardsAdded = [].obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UCustomAppBar(
              showBackArrow: true,
              leadingIcon: "leadingIcon",
              title: Text("Payment"),
            ),
            SizedBox(
                height: 180,
                child: ListView.builder(
                    itemCount: controller.cardList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      return PaymentCardList(
                          title: controller.cardList[index]['title'],
                          img: controller.cardList[index]['icon'],
                          index: index);
                    })),
            Obx(
              () => Visibility(
                visible: visibilityCard,
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: SizedBox(
                      height: 300,
                      width: double.infinity,
                      child: ListView.builder(
                        itemBuilder: (_, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Obx(
                              () => InkWell(
                                onTap: () => controller.onCardPressed(index),
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: const Color(0xffF0F5FA),
                                      border:
                                          controller.selectedCard.value == index
                                              ? Border.all(
                                                  color: Colors.orange,
                                                  width: 2)
                                              : Border.all(
                                                  width: 2,
                                                  color: Colors.transparent)),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "Master Card",
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                  "assets/icons/mastercard_small_icon.png"),
                                              const SizedBox(
                                                width: 7,
                                              ),
                                              Text(
                                                cardsAdded[index],
                                                style: const TextStyle(
                                                    fontSize: 16),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      IconButton(
                                        icon: Image.asset(
                                            "assets/icons/down_polygon.png"),
                                        onPressed: () {},
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        itemCount: cardsAdded.length,
                        scrollDirection: Axis.vertical,
                      ),
                    )),
              ),
            ),
            Obx(
              () => Visibility(
                visible: visibilityNoCard,
                child: Padding(
                  padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
                  child: Container(
                    padding: const EdgeInsets.only(
                        left: 50, right: 50, top: 30, bottom: 30),
                    decoration: BoxDecoration(
                      color: Color(0xffF7F8F9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset("assets/icons/atm_card.png"),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          "No master card added$receivedValue",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          textAlign: TextAlign.center,
                          "You can add a mastercard and save it for later",
                          style:
                              TextStyle(fontSize: 16, color: Color(0xff2D2D2D)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: SizedBox(
                width: double.infinity,
                height: 62,
                child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        side: const BorderSide(color: Color(0xffEDEDED))),
                    icon: Image.asset("assets/icons/plus_icon_orange.png"),
                    onPressed: () async {
                      final result = await Get.to(AddCardScreen());
                      if (result != null) {
                        receivedValue.value = result;
                        visibilityCard = true;
                        visibilityNoCard = false;
                        cardsAdded.add(result);
                        print("$result");
                      }
                    },
                    label: const Text(
                      "ADD CARD",
                      style: TextStyle(color: Colors.orange, fontSize: 14),
                    )),
              ),
            ),
            const SizedBox(
              height: 40,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                Text(
                  "TOTAL :",
                  style: TextStyle(fontSize: 14, color: Color(0xffA0A5BA)),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "\$96",
                  style: TextStyle(
                    fontSize: 30,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                left: 24.0, right: 24, bottom: 20, top: 20),
            child: UElevatedButton(
                btnTitle: "PAY & CONFIRM",
                onPressed: () {
                  if (controller.selectedButton.value == 0 ||
                      cardsAdded.isNotEmpty) {
                    Get.to(const PaymentSuccessFullScreen());
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Add Card")));
                  }
                }),
          ),
        ],
      ),
    );
  }
}
