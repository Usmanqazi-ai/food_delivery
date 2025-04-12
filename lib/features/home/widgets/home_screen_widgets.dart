import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:food_delivery/features/authentication/user_repository.dart';
import 'package:food_delivery/features/home/PostDataScreen.dart';
import 'package:food_delivery/features/home/screens/add_Items_screen.dart';
import 'package:food_delivery/features/home/screens/add_categories_screen.dart';
import 'package:food_delivery/features/home/screens/search_from_list.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../commen/categories_repositories/categories_repositories.dart';
import '../../../commen/controllers/categories_dropdown_controller.dart';
import '../../../commen/widgets/custom_app_bar/custom_app_bar.dart';
import '../../../commen/widgets/dialogs/cat_del_diloge.dart';
import '../../../utils/constants/colors/UColors.dart';
import '../../cart/screens/cart_screen.dart';
import '../controllers/home_controller.dart';
import '../models/FoodListModel.dart';
import '../screens/restaurant_view.dart';
import '../screens/search_screen.dart';

class HomeScreenWidgets extends StatefulWidget {
  const HomeScreenWidgets({
    super.key,
    required this.controller,
    required this.drawerController,
  });

  final UHomeController controller;
  final ZoomDrawerController drawerController;

  @override
  State<HomeScreenWidgets> createState() => _HomeScreenWidgetsState();
}

class _HomeScreenWidgetsState extends State<HomeScreenWidgets> {
  Future<List<FoodListModel>> getFoodListModel() async {
    var header = {
      "x-rapidapi-key": "5137a25770msh54facbb39379f37p106f2cjsn1c396a9b010e",
      "x-rapidapi-host": "burgers-hub.p.rapidapi.com"
    };
    final response = await http.get(
        Uri.parse("https://burgers-hub.p.rapidapi.com/burgers"),
        headers: header);
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => FoodListModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  final controller = Get.put(UHomeController());

  DropdownController get instance => Get.find();
  final repoController = Get.put(UserRepository());

  final categoriesRepositories = Get.put(CategoriesRepositories());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UCustomAppBar(
        leadingIconOnPressed: () => widget.drawerController.toggle!(),
        showBackArrow: false,
        leadingIcon: "assets/icons/menu_icon.png",
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "DELIVER TO",
              style: TextStyle(
                  fontFamily: "OpenSans_Bold",
                  color: UColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w900),
            ),
            SizedBox(
              height: 5,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(repoController.emailCurrentUser.value,
                    style: TextStyle(
                      fontSize: 12,
                    ))),

                Padding(
                  padding: EdgeInsets.only(left: 8.0, top: 6),
                  child:
                      Image(image: AssetImage("assets/icons/down_polygon.png")),
                )

                // icon: Image.asset("assets/icons/down_polygon.png")
              ],
            )
          ],
        ),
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
                    onPressed: () => Get.to(CartScreen()),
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
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                    )),
              )
            ],
          )
        ],
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text.rich(TextSpan(children: [
                  TextSpan(
                      text: "Hey ${repoController.currentUser},",
                      style: TextStyle(fontSize: 15)),
                  TextSpan(
                      text: ' Good Afternoon!',
                      style: TextStyle(
                          fontFamily: "OpenSans_Bold",
                          fontWeight: FontWeight.bold,
                          fontSize: 12))
                ])),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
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
                    borderRadius: BorderRadius.circular(10),
                    color: UColors.textFilled),
                child: GestureDetector(
                  onTap: () => Get.to(SearchScreen()),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Image.asset("assets/icons/search_icon.png"),
                      ),
                      const Text(
                        "Search dishes, restaurants",
                        style: TextStyle(
                          color: Color(0xFF676767),
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "All Categories",
                    style: TextStyle(
                      fontFamily: "OpenSans_Regular",
                      fontSize: 20,
                    ),
                  ),
                  TextButton.icon(
                    iconAlignment: IconAlignment.end,
                    onPressed: () => {Get.to(SearchFromList())},
                    icon: Image.asset("assets/icons/see_all_icon.png"),
                    label: const Text(
                      "See All",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.isVisible.value,
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('items')
                      .snapshots(),
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    }
                    if (snapshot.connectionState == ConnectionState.active) {
                      QuerySnapshot querySnapsot = snapshot.data;
                      List<QueryDocumentSnapshot> listQueryDocCat =
                          querySnapsot.docs;
                      return SizedBox(
                        height: 100,
                        child: ListView.builder(
                          itemBuilder: (_, index) {
                            if (index == listQueryDocCat.length) {
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: IconButton(
                                  color: Colors.black,
                                  onPressed: () {
                                    Get.to(AddCategoriesScreen());
                                  },
                                  iconSize: 40,
                                  icon: Icon(
                                    Icons.add_circle_outline_rounded,
                                  ),
                                ),
                              );
                            } else {
                              QueryDocumentSnapshot docCat =
                                  listQueryDocCat[index];
                              return InkWell(
                                  onTap: () {
                                    controller.onPressed(docCat["id"]);
                                  },
                                  child: Stack(children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          color: Colors.white,
                                          boxShadow: const [
                                            BoxShadow(
                                              offset: Offset(
                                                1.0,
                                                1.0,
                                              ),
                                              blurRadius: 0.2,
                                              spreadRadius: 0.2,
                                            ),
                                            //BoxShadow
                                            BoxShadow(
                                              color: Colors.white,
                                              offset: Offset(0.0, 0.0),
                                              blurRadius: 3.5,
                                              spreadRadius: 3.5,
                                            ),
                                            //BoxShadow
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                color: Color(0xff98A8B8),
                                              ),
                                              child: const Image(
                                                alignment: Alignment.center,
                                                image: AssetImage(
                                                    "assets/images/apple_icon.png"),
                                                height: 40,
                                                width: 40,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Text("${docCat['item Name']}")
                                          ],
                                        ),
                                      ),
                                    )
                                  ]));
                            }
                          },
                          shrinkWrap: true,
                          itemCount: listQueryDocCat.length + 1,
                          scrollDirection: Axis.horizontal,
                        ),
                      );
                    } else {
                      return CircularProgressIndicator(
                        color: UColors.primary,
                      );
                    }
                  },
                ),
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.onTap.value,
                child: StreamBuilder(
                  stream: FirebaseFirestore.instance
                      .collection('Categories')
                      .where('catId', isEqualTo: controller.selectedCatId)
                      .snapshots(),
                  builder:
                      (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                    if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    }
                    if (snapshot.connectionState == ConnectionState.active) {
                      List<QueryDocumentSnapshot> listQueryDocItems =
                          snapshot.data!.docs;
                      return SizedBox(
                        height: 200,
                        child: ListView.builder(
                          itemBuilder: (_, index) {
                            if (index == listQueryDocItems.length) {
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: IconButton(
                                  color: Colors.black,
                                  onPressed: () {
                                    Get.to(AddItemsScreen());
                                  },
                                  iconSize: 40,
                                  icon: Icon(
                                    Icons.add_circle_outline_rounded,
                                  ),
                                ),
                              );
                            } else {
                              QueryDocumentSnapshot docCat =
                                  listQueryDocItems[index];
                              return InkWell(
                                  onTap: () {
                                    controller.onPressed(docCat["id"]);
                                  },
                                  child: Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Container(
                                          width: 150,
                                          padding: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            color: Colors.white,
                                            boxShadow: const [
                                              BoxShadow(
                                                offset: Offset(2.0, 2.0),
                                                blurRadius: 1.2,
                                                spreadRadius: 1.2,
                                              ),
                                              BoxShadow(
                                                color: Colors.white,
                                                offset: Offset(3.0, 3.0),
                                                blurRadius: 3.5,
                                                spreadRadius: 3.5,
                                              ),
                                            ],
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(1),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    color: Color(0xff98A8B8),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                  listQueryDocItems[index]
                                                      ["itemName"],
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  SizedBox(
                                                    width: 50,
                                                    child: Text(
                                                      listQueryDocItems[index]
                                                          ["catName"],
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                          fontSize: 14),
                                                    ),
                                                  ),
                                                  Spacer(),
                                                  Text(
                                                    '\$${listQueryDocItems[index]["price"]}',
                                                    style:
                                                        TextStyle(fontSize: 16),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: InkWell(
                                          child: Image.asset(
                                              "assets/icons/cross_icon.png"),
                                          onTap: () {
                                            print("Delete button clicked");
                                            Get.dialog(
                                              CatDelDialog(
                                                categoriesRepositories:
                                                    categoriesRepositories,
                                                id: docCat["id"],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      Positioned(
                                        left: 3,
                                        child: InkWell(
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.grey,
                                                borderRadius:
                                                    BorderRadius.circular(100)),
                                            padding: EdgeInsets.all(3),
                                            child: Icon(
                                              Icons.edit_outlined,
                                              size: 15,
                                              color: Colors.blueGrey,
                                            ),
                                          ),
                                          onTap: () {
                                            Get.to(AddItemsScreen(),
                                                arguments: [
                                                  {"first": true},
                                                  {
                                                    "second":
                                                        listQueryDocItems[index]
                                                            ["itemName"],
                                                    "third":
                                                        listQueryDocItems[index]
                                                            ["price"],
                                                    "forth":
                                                        listQueryDocItems[index]
                                                            ["catName"],
                                                    "id":
                                                        listQueryDocItems[index]
                                                            ["id"],
                                                    "catId":
                                                        listQueryDocItems[index]
                                                            ["catId"],
                                                  }
                                                ]);
                                          },
                                        ),
                                      ),
                                    ],
                                  ));
                            }
                          },
                          shrinkWrap: true,
                          itemCount: listQueryDocItems.length + 1,
                          scrollDirection: Axis.horizontal,
                        ),
                      );
                    } else {
                      return Center(
                          child: CircularProgressIndicator(
                        color: UColors.primary,
                      ));
                    }
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Open Restaurant",
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                  TextButton.icon(
                    iconAlignment: IconAlignment.end,
                    onPressed: () => Get.to(PostDataScreen()),
                    icon: Image.asset("assets/icons/see_all_icon.png"),
                    label: const Text(
                      "See All",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            FutureBuilder(
                future: getFoodListModel(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Text("Loading"); // Loading state
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text("No products found"));
                  } else {
                    List<FoodListModel> foodList = snapshot.data!;
                    return ListView.builder(
                        shrinkWrap: true,
                        itemCount: foodList.length,
                        physics: const NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemBuilder: (_, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: GestureDetector(
                              onTap: () => Get.to(const RestaurantView()),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: double.infinity,
                                    height: 160,
                                    decoration: BoxDecoration(
                                        color: Colors.blue,
                                        borderRadius:
                                            BorderRadius.circular(20)),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image(
                                          fit: BoxFit.cover,
                                          image: AssetImage(foodList[index]
                                                  .images![index]
                                                  .sm
                                                  .toString() ??
                                              "")),
                                    ),
                                  ),
                                  Text(
                                    foodList[index].desc.toString(),
                                    style: TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    foodList[index]
                                            .ingredients![index]
                                            .name
                                            .toString() ??
                                        "",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.grey),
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
                                            image: AssetImage(
                                                "assets/icons/Clock.png")),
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
                          );
                        });
                  }
                })
          ],
        ),
      ),
    );
  }
}
