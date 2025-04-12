import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/sign_in_screen.dart';
import 'package:food_delivery/features/authentication/user_repository.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final auth = FirebaseAuth.instance;
  final controller = Get.put(UserRepository());

  Future logOut() async {
    Get.dialog(Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0)), //this right here
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: const Color(0xffF0F5FA),
            ),
            height: 150,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text(
                    "You Want to Log Out!",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 100,
                        height: 38,
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                )),
                            onPressed: () {
                              auth.signOut().then((onValue) {
                                Get.offAll(SignInScreen());
                              }).onError((error, stackTrace) {
                                FirebaseToast().showToastMsg(error.toString());
                              });
                            },
                            child: const Text(
                              "Sign out",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            )),
                      ),
                      SizedBox(
                        width: 50,
                      ),
                      SizedBox(
                        height: 38,
                        width: 100,
                        child: OutlinedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Colors.orange,
                                style: BorderStyle.solid,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              )),
                          child: Text(
                            "Cancel",
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ))));
  }

  Future deleteAccount() async {
    Get.dialog(Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0)), //this right here
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: const Color(0xffF0F5FA),
            ),
            height: 170,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Text(
                    "You Want to Delete Account!",
                    style: TextStyle(fontSize: 20),
                  ),
                  Text(
                    "WARNING!",
                    style: TextStyle(fontSize: 20, color: Colors.red),
                  ),
                  Text(
                    "Account should be deleted permanently",
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 100,
                        height: 38,
                        child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                )),
                            onPressed: () {},
                            child: const Text(
                              "Delete",
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            )),
                      ),
                      SizedBox(
                        width: 50,
                      ),
                      SizedBox(
                        height: 38,
                        width: 100,
                        child: OutlinedButton(
                          onPressed: () {
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Colors.orange,
                                style: BorderStyle.solid,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              )),
                          child: Text(
                            "Cancel",
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ))));
  }
}
