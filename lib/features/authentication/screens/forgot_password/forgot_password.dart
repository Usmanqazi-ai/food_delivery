import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:get/get.dart';

import '../../../../Commen/widgets/elevated_button.dart';
import '../../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../controllers/text_filled_controller/text_filled_controller.dart';
import '../sign_in_screens/widgets/auth_screens_header.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UTextFilledController());
    TextEditingController textController = TextEditingController();
    FirebaseAuth auth = FirebaseAuth.instance;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UAuthHeader(
              title: 'Forgot Password',
              subtitle: 'Please sign in to your existing account',
              isBackButtonVisible: true,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Form(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text("EMAIL",
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.bold)),
                  ),
                  UTextFilled(
                    hint: 'qwert123@gmail.com',
                    textEditingController: textController,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  UElevatedButton(
                      btnTitle: 'Send Code',
                      onPressed: () => {
                            controller.showIndicator(),
                            auth
                                .sendPasswordResetEmail(
                                    email: textController.text.toString())
                                .then((onValue) {
                              controller.hideIndicator();
                              FirebaseToast().showToastMsg(
                                  "Email sent! please check email");
                            }).onError((error, stackTrace) {
                              controller.hideIndicator();
                              FirebaseToast().showToastMsg(error.toString());
                            }),
                            // Get.to(const VerificationScreen())
                          }),
                ],
              )),
            ),
          ],
        ),
      ),
    );
  }
}
