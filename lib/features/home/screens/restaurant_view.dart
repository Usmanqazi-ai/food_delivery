import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/commen/widgets/dialogs/fillter_dialog.dart';
import 'package:get/get.dart';

class RestaurantView extends StatelessWidget {
  const RestaurantView({super.key});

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
              leadingIcon: "",
              title: const Text("Restaurant"),
              actions: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xFFECF0F4)),
                  child: IconButton(
                      onPressed: () => Get.dialog(UFillterDialog()),
                      icon: Image.asset(
                        "assets/icons/more_icon.png",
                      )),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                width: double.infinity,
                height: 150,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(30)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: const Image(
                      fit: BoxFit.cover,
                      image: AssetImage("assets/images/banner_1.jpg")),
                ),
              ),
            ),
            const Padding(
              padding:
                  EdgeInsets.only(right: 24.0, left: 24.0, top: 15, bottom: 10),
              child: Text(
                "Spicy restaurant",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: Text(
                "Maecenas sed diam eget risus varius blandit sit amet non magna. Integer posuere erat a ante venenatis dapibus posuere velit aliquet.",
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
            SizedBox(
              height: 20,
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
                        onPressed: () {},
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
              padding:
                  EdgeInsets.only(right: 24.0, left: 24.0, top: 15, bottom: 10),
              child: Text(
                "Burger (1)",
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
                    onTap: () {},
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
                                  "Burger Ferguson",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold),
                                ),
                                const Text(
                                  "Spicy restaurant",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "\$40",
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
          ],
        ),
      ),
    );
  }
}
