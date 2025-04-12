import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:food_delivery/commen/services/notification_services.dart';
import 'package:food_delivery/commen/widgets/dialogs/popup_dialoge.dart';
import 'package:food_delivery/features/home/controllers/home_controller.dart';
import 'package:food_delivery/features/home/models/FoodListModel.dart';
import 'package:food_delivery/features/home/widgets/drawer_menu.dart';
import 'package:get/get.dart';

import '../widgets/home_screen_widgets.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final drawerController = ZoomDrawerController();

  NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
    super.initState();
    notificationServices.getToken();
    notificationServices.setupInteractMessage(context);
    notificationServices.requestNotificationPermission();
    notificationServices.firebaseInit(context);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UHomeController());
    Future.delayed(const Duration(seconds: 3000), () {
      Get.dialog(const UPopupDialog(), barrierDismissible: false);
    });
    return ZoomDrawer(
        controller: drawerController,
        shadowLayer1Color: Colors.orange.shade100,
        shadowLayer2Color: Colors.orange,
        borderRadius: 50.0,
        showShadow: true,
        menuBackgroundColor: Colors.orange.shade300,
        slideWidth: MediaQuery.of(context).size.width * 0.69,
        menuScreen: DrawerMenu(
          drawerController: drawerController,
        ),
        mainScreen: HomeScreenWidgets(
          controller: controller,
          drawerController: drawerController,
        ));
  }
}
