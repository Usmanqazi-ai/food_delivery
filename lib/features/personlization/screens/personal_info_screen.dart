import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/personlization/screens/edit_profile_screen.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../authentication/user_repository.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repoController = Get.put(UserRepository());
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            UCustomAppBar(
              showBackArrow: true,
              leadingIcon: "",
              actions: [
                TextButton(
                  onPressed: () => {Get.to(EditProfileScreen())},
                  child: const Text(
                    "EDIT",
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.orange,
                        decorationColor: Colors.orange,
                        decoration: TextDecoration.underline),
                  ),
                )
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
                    ListTile(
                      leading: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: Image.asset(
                            "assets/icons/proflie_icon_orange.png",
                          )),
                      title: const Text(
                        "Full Name",
                        style: TextStyle(fontSize: 16),
                      ),
                      subtitle: Obx(
                        () => Text(
                          repoController.currentUser.value,
                          style:
                              TextStyle(fontSize: 14, color: Color(0xff6B6E82)),
                        ),
                      ),
                    ),
                    ListTile(
                      onTap: () async {
                        final Uri url = Uri(
                            scheme: "mailto",
                            path: repoController.emailCurrentUser.value);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url);
                        } else {
                          print("Not Launch");
                        }
                      },
                      leading: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: Colors.white,
                          ),
                          child: Image.asset(
                            "assets/icons/email_icon.png",
                          )),
                      title: const Text(
                        "EMAIL",
                        style: TextStyle(fontSize: 16),
                      ),
                      subtitle: Text(
                        repoController.emailCurrentUser.value,
                        style:
                            TextStyle(fontSize: 14, color: Color(0xff6B6E82)),
                      ),
                    ),
                    Obx(
                      () => ListTile(
                        onTap: () async {
                          final Uri url =
                              Uri(scheme: "tel", path: "00000000000");
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          } else {
                            print("Not Launch");
                          }
                        },
                        leading: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: Colors.white,
                            ),
                            child: Image.asset(
                              "assets/icons/call_icon.png",
                            )),
                        title: const Text(
                          "PHONE NUMBER",
                          style: TextStyle(fontSize: 16),
                        ),
                        subtitle: Text(
                          repoController.phoneNumCurrentUser.value,
                          style:
                              TextStyle(fontSize: 14, color: Color(0xff6B6E82)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
