import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/home/controllers/food_detail_controller.dart';
import 'package:get/get.dart';

import '../../../commen/widgets/bottom_sheets/add_cart_btm_sheet.dart';

class FoodDetail extends StatelessWidget {
  FoodDetail({super.key});
  final FoodDetailController controller = Get.put(FoodDetailController());

  @override
  Widget build(BuildContext context) {
    int bgColor = 0xffF0F5FAFF;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const UCustomAppBar(
              showBackArrow: true,
              leadingIcon: "",
              title: Text("Detail"),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 185,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(30)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: const Image(
                          fit: BoxFit.cover,
                          image: AssetImage("assets/images/banner_1.jpg")),
                    ),
                  ),
                  Positioned(
                    bottom: 2,
                    right: 3,
                    child: IconButton(
                        style: IconButton.styleFrom(
                            backgroundColor: Colors.white.withOpacity(0.3)),
                        onPressed: () {},
                        icon: Image.asset("assets/icons/heart_icon.png")),
                  )
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xffEDEDED))),
                label: const Text(
                  "Uttora Coffe House",
                  style: TextStyle(
                      color: Colors.black, fontSize: 14, fontFamily: ""),
                ),
                iconAlignment: IconAlignment.start,
                icon: Image.asset("assets/icons/btn_img.png"),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 6),
              child: Text(
                "Pizza Calzone European",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Prosciutto e funghi is a pizza variety that is topped with tomato sauce.",
                style: TextStyle(fontSize: 14, color: Color(0xffA0A5BA)),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Image(image: AssetImage("assets/icons/Star 1.png")),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "4.7",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Image(image: AssetImage("assets/icons/Delivery.png")),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("Free",
                        style: TextStyle(
                          fontSize: 16,
                        )),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Image(image: AssetImage("assets/icons/Clock.png")),
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "20 Min",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
              child: Row(
                children: [
                  const Text(
                    "Size:",
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Row(
                      children: List.generate(
                    controller.sizes.length,
                    (index) => Obx(() => UCircleBtn(index, controller.sizes)),
                  ))
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Ingridents",
                style: TextStyle(fontSize: 13),
              ),
            ),
            SizedBox(
              height: 60,
              child: ListView.builder(
                itemBuilder: (_, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: const Color(0xffFFEBE4)),
                        child: const Image(
                            image: AssetImage("assets/icons/ingrident_1.png"))),
                  );
                },
                shrinkWrap: true,
                itemCount: 8,
                scrollDirection: Axis.horizontal,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
          decoration: const BoxDecoration(
              color: Color(0xffF0F5FA),
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30), topLeft: Radius.circular(30))),
          child: const UAddCartBtmSheet()),
    );
  }

  Widget UCircleBtn(int index, List<String> title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: GestureDetector(
        onTap: () {
          controller.onPressed(index);
        },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: controller.selectedButton.value == index
                ? Colors.orange // Selected button color
                : const Color(0xffF0F5FA),
          ), // Unselected button color),
          child: Text(
            title[index],
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
