import 'package:flutter/material.dart';
import 'package:food_delivery/features/personlization/screens/my_orders_screen.dart';
import 'package:food_delivery/features/personlization/screens/profile_screens.dart';
import 'package:get/get.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key, this.drawerController});

  final drawerController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 30.0, left: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  drawerController.toggle?.call();
                },
                icon: const Icon(
                  Icons.close,
                  size: 30,
                  color: Colors.black,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: () =>
                    {Get.to(ProfileScreen()), drawerController.toggle?.call()},
                child: const Row(
                  children: [
                    Icon(
                      Icons.person_outlined,
                      size: 30,
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text(
                      "Profile",
                      style: TextStyle(fontSize: 20),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              GestureDetector(
                onTap: () =>
                    {Get.to(MyOrdersScreen()), drawerController.toggle?.call()},
                child: const Row(
                  children: [
                    Icon(
                      Icons.food_bank_outlined,
                      size: 30,
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Text(
                      "My Orders",
                      style: TextStyle(fontSize: 20),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
