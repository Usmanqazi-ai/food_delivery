import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/personlization/controllers/profile_controller.dart';
import 'package:food_delivery/features/personlization/screens/delete_screen.dart';
import 'package:food_delivery/features/personlization/screens/my_address_screen.dart';
import 'package:food_delivery/features/personlization/screens/notification_screen.dart';
import 'package:food_delivery/features/personlization/screens/personal_info_screen.dart';
import 'package:food_delivery/features/personlization/screens/widgets/perofile_list_tile.dart';
import 'package:get/get.dart';

import '../../authentication/user_repository.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final repoController = Get.put(UserRepository());
  final List<String> title = [
    'Cart',
    'Favourite',
    'Notifications',
    'Payment Method'
  ];
  final List<String> title2 = [
    'FAQs',
    'User Reviews',
    'Settings',
  ];
  final List<String> leadingIconList = [
    'assets/icons/cart_icon_blue.png',
    'assets/icons/favourite_icon.png',
    'assets/icons/notification_icon.png',
    'assets/icons/card_icon_blue.png'
  ];
  final List<String> leadingIconList2 = [
    'assets/icons/faqs_icon.png',
    'assets/icons/user_review_icon.png',
    'assets/icons/settings_icon.png',
  ];

  final ProfileController controller = Get.put(ProfileController());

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
              title: const Text("Profile"),
              actions: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: const Color(0xFFECF0F4)),
                  child: IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        "assets/icons/more_icon.png",
                      )),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  SizedBox(height: 100, width: 100, child: CircleAvatar()),
                  SizedBox(
                    width: 20,
                  ),
                  Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          repoController.currentUser.value.toUpperCase(),
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 20),
                        ),
                        Text(
                          repoController.bioCurrentUser.value,
                          style:
                              TextStyle(color: Color(0xffA0A5BA), fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF6F8FA)),
                child: Column(
                  children: [
                    ProfileListTile(
                      title: 'Personal Info',
                      leadingIcon: 'assets/icons/proflie_icon_orange.png',
                      onTap: () => {Get.to(const PersonalInfoScreen())},
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: Image.asset(
                            "assets/icons/address_icon.png",
                          )),
                      title: const Text(
                        "Address",
                        style: TextStyle(fontSize: 16),
                      ),
                      trailing: Image.asset("assets/icons/forword_icon.png"),
                      onTap: () => {Get.to(MyAddressScreen())},
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.only(
                    bottom: 10, top: 10, left: 10, right: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF6F8FA)),
                child: ProfileListTile(
                  title: "Notifications",
                  onTap: () => Get.to(NotificationScreen()),
                  leadingIcon: 'assets/icons/notification_icon.png',
                ),
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                  padding:
                      const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color(0xffF6F8FA)),
                  child: ListView.builder(
                      itemCount: title2.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (_, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.0),
                          child: ProfileListTile(
                            title: title2[index],
                            leadingIcon: leadingIconList2[index],
                          ),
                        );
                      })),
            ),
            const SizedBox(
              height: 30,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF6F8FA)),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: Image.asset(
                            "assets/icons/logout_icon.png",
                          )),
                      title: const Text(
                        "Log Out",
                        style: TextStyle(fontSize: 16),
                      ),
                      trailing: Image.asset("assets/icons/forword_icon.png"),
                      onTap: controller.logOut,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF6F8FA)),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                            size: 20,
                          )),
                      title: const Text(
                        "Delete Account ",
                        style: TextStyle(fontSize: 16),
                      ),
                      trailing: Image.asset("assets/icons/forword_icon.png"),
                      onTap: () {
                        Get.to(() => DeleteScreen());
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
