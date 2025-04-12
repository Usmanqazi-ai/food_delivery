import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/home/screens/food_detail.dart';
import 'package:food_delivery/features/home/screens/restaurant_view.dart';
import 'package:get/get.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});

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
              title: OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xffEDEDED))),
                label: const Text(
                  "Burger",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      fontFamily: ""),
                ),
                iconAlignment: IconAlignment.end,
                icon: Image.asset("assets/icons/down_polygon_orange.png"),
              ),
              leadingIcon: '',
              actions: [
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
                const SizedBox(
                  width: 10,
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xFFECF0F4)),
                  child: IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        "assets/icons/filter_icon.png",
                      )),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Popular Burgers",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: GridView.builder(
                itemCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 200),
                itemBuilder: (_, index) => Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: GestureDetector(
                    onTap: () => Get.to(FoodDetail()),
                    child: Container(
                      alignment: Alignment.center,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Container(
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
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "European Pizza",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  "Uttora Coffee House",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "\$45",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          color: Colors.orange),
                                      child: Image.asset(
                                          "assets/icons/add_icon.png"),
                                    )
                                  ],
                                )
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
                                image:
                                    AssetImage("assets/images/apple_icon.png"),
                                height: 90,
                                width: 130,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24.0,
              ),
              child: Text(
                "Open Restaurant",
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            ),
            ListView.builder(
                shrinkWrap: true,
                itemCount: 9,
                physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemBuilder: (_, index) {
                  return GestureDetector(
                    onTap: () => Get.to(const RestaurantView()),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: double.infinity,
                              height: 160,
                              decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(20)),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: const Image(
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                        "assets/images/banner_1.jpg")),
                              ),
                            ),
                            const Text(
                              "Rose Garden Restaurant",
                              style: TextStyle(fontSize: 20),
                            ),
                            const Text(
                              "Burger - Chiken - Riche - Wings ",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [
                                  Image(
                                      image: AssetImage(
                                          "assets/icons/Star 1.png")),
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      "4.7",
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  Image(
                                      image: AssetImage(
                                          "assets/icons/Delivery.png")),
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
                                  Image(
                                      image:
                                          AssetImage("assets/icons/Clock.png")),
                                  Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      "20 Min",
                                      style: TextStyle(fontSize: 16),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }),
          ],
        ),
      ),
    );
  }
}
