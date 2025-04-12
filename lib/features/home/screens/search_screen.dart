import 'package:flutter/material.dart';
import 'package:food_delivery/features/home/controllers/search_screen_controller.dart';
import 'package:get/get.dart';

import '../../../commen/widgets/custom_app_bar/custom_app_bar.dart';
import '../../../utils/constants/colors/UColors.dart';
import 'food_screen.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  final USearchScreenController controller = Get.put(USearchScreenController());
  final FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UCustomAppBar(
              showBackArrow: true,
              title: const Text("Search"),
              actions: [
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.black,
                      ),
                      child: IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            "assets/icons/cart_icon.png",
                          )),
                    ),
                    Positioned(
                      right: 0,
                      child: Container(
                          height: 25,
                          width: 25,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: UColors.primary,
                          ),
                          child: const Center(
                            child: Text(
                              "2",
                              style:
                                  TextStyle(fontSize: 14, color: Colors.white),
                            ),
                          )),
                    ),
                  ],
                )
              ],
              leadingIcon: '',
            ),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 4, right: 10, left: 10, bottom: 4),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: UColors.textFilled,
                  ),
                  child: TextField(
                    focusNode: focusNode,
                    onChanged: controller.updateSearch,
                    textAlign: TextAlign.justify,
                    decoration: InputDecoration(
                      hintStyle:
                          const TextStyle(fontSize: 16, color: Colors.black45),
                      hintText: controller.labelText.value,
                      border: InputBorder.none,
                      prefixIcon: const Icon(Icons.search),
                    ),
                    onTap: () => controller.toggleListVisibility(false),
                  ),
                )),
            Obx(
              () => Visibility(
                visible: controller.showList.value,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 10),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(
                              1.0,
                              1.0,
                            ),
                            blurRadius: 0.2,
                            spreadRadius: 0.2,
                          ), //BoxShadow
                          BoxShadow(
                            color: Colors.white,
                            offset: Offset(1.0, 1.0),
                            blurRadius: 1.5,
                            spreadRadius: 1.5,
                          ), //BoxShadow
                        ],
                        color: Colors.grey.shade100),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: controller.filteredList.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(controller.filteredList[index]),
                          onTap: () {
                            Get.to(const FoodScreen());
                            focusNode.unfocus();
                            controller.toggleListVisibility(false);
                            controller.setText(controller.filteredList[index]);
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Recent Keywords",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                itemBuilder: (_, index) {
                  return Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Color(0xffEDEDED))),
                        onPressed: () => Get.to(const FoodScreen()),
                        child: const Text(
                          "Burger ",
                          style: TextStyle(color: Colors.black),
                        )),
                  );
                },
                shrinkWrap: true,
                itemCount: 6,
                scrollDirection: Axis.horizontal,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Suggested Restaurants",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(
              height: 300,
              child: ListView.builder(
                itemBuilder: (_, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(1),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xff98A8B8),
                              ),
                              child: const Image(
                                alignment: Alignment.center,
                                image:
                                    AssetImage("assets/images/apple_icon.png"),
                                height: 57,
                                width: 61,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Pansi Restaurant",
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    Image(
                                        image: AssetImage(
                                            "assets/icons/Star 1.png")),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "4.7",
                                      style: TextStyle(fontSize: 16),
                                    )
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Divider()
                      ],
                    ),
                  );
                },
                shrinkWrap: true,
                itemCount: 3,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Popular Fast Food",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
            Wrap(
                runSpacing: 10,
                spacing: 1,
                alignment: WrapAlignment.start,
                direction: Axis.horizontal,
                children: [
                  Container(
                    width: 170,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.red,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          height: 150,
                          padding: const EdgeInsets.only(
                              right: 10, left: 10, bottom: 10),
                          decoration: const BoxDecoration(
                            color: Colors.white60,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(100),
                              topRight: Radius.circular(100),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  offset: Offset(
                                    2.0,
                                    2.0,
                                  ),
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                  color: Colors.grey), //BoxShadow
                              BoxShadow(
                                color: Colors.white,
                                offset: Offset(3.0, 3.0),
                                blurRadius: 2,
                                spreadRadius: 1,
                              ), //BoxShadow
                            ],
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "European Pizza",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Uttora Coffee House",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 7,
                          child: Container(
                            padding: const EdgeInsets.only(left: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: const Color(0xff98A8B8),
                            ),
                            child: const Image(
                              image: AssetImage("assets/images/apple_icon.png"),
                              height: 90,
                              width: 130,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 170,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          height: 150,
                          padding: const EdgeInsets.only(
                              right: 10, left: 10, bottom: 10),
                          decoration: const BoxDecoration(
                            color: Colors.white60,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(100),
                              topRight: Radius.circular(100),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  offset: Offset(
                                    2.0,
                                    2.0,
                                  ),
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                  color: Colors.grey), //BoxShadow
                              BoxShadow(
                                color: Colors.white,
                                offset: Offset(3.0, 3.0),
                                blurRadius: 2,
                                spreadRadius: 1,
                              ), //BoxShadow
                            ],
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "European Pizza",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Uttora Coffee House",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 7,
                          child: Container(
                            padding: const EdgeInsets.only(left: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: const Color(0xff98A8B8),
                            ),
                            child: const Image(
                              image: AssetImage("assets/images/apple_icon.png"),
                              height: 90,
                              width: 130,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 170,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          height: 150,
                          padding: const EdgeInsets.only(
                              right: 10, left: 10, bottom: 10),
                          decoration: const BoxDecoration(
                            color: Colors.white60,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(100),
                              topRight: Radius.circular(100),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  offset: Offset(
                                    2.0,
                                    2.0,
                                  ),
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                  color: Colors.grey), //BoxShadow
                              BoxShadow(
                                color: Colors.white,
                                offset: Offset(3.0, 3.0),
                                blurRadius: 2,
                                spreadRadius: 1,
                              ), //BoxShadow
                            ],
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "European Pizza",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Uttora Coffee House",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 7,
                          child: Container(
                            padding: const EdgeInsets.only(left: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: const Color(0xff98A8B8),
                            ),
                            child: const Image(
                              image: AssetImage("assets/images/apple_icon.png"),
                              height: 90,
                              width: 130,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 170,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                    ),
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
                          height: 150,
                          padding: const EdgeInsets.only(
                              right: 10, left: 10, bottom: 10),
                          decoration: const BoxDecoration(
                            color: Colors.white60,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(100),
                              topRight: Radius.circular(100),
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                  offset: Offset(
                                    2.0,
                                    2.0,
                                  ),
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                  color: Colors.grey), //BoxShadow
                              BoxShadow(
                                color: Colors.white,
                                offset: Offset(3.0, 3.0),
                                blurRadius: 2,
                                spreadRadius: 1,
                              ), //BoxShadow
                            ],
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "European Pizza",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Uttora Coffee House",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: 7,
                          child: Container(
                            padding: const EdgeInsets.only(left: 5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: const Color(0xff98A8B8),
                            ),
                            child: const Image(
                              image: AssetImage("assets/images/apple_icon.png"),
                              height: 90,
                              width: 130,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ])
          ],
        ),
      ),
    );
  }
}
