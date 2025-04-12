import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/features/authentication/controllers/text_filled_controller/text_filled_controller.dart';
import 'package:food_delivery/features/authentication/user_repository.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../commen/firebase_toast_msg.dart';
import '../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../authentication/screens/sign_in_screens/widgets/auth_screens_header.dart';

class DeleteScreen extends StatelessWidget {
  DeleteScreen({super.key});
  final _formKey = GlobalKey<FormState>();
  final controller = Get.put(UTextFilledController());
  final repoController = Get.put(UserRepository());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UAuthHeader(
              title: 'Delete Account',
              subtitle: 'Please sign in to your existing account',
              isBackButtonVisible: true,
            ),
            Form(
                key: _formKey,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("EMAIL",
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold)),
                      SizedBox(
                        height: 8,
                      ),
                      UTextFilled(
                        hint: 'qwert123@gmail.com',
                        textEditingController: controller.emailDeleteController,
                        validator: controller.validateEmail,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          "PASSWORD",
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Obx(
                        () => UTextFilled(
                          hint: 'Password',
                          textEditingController:
                              controller.passwordDeleteController,
                          validator: controller.validatePassword,
                          isPassword: controller.isVisible.value,
                          endIcon: IconButton(
                              onPressed: controller.isPasswordVisible,
                              icon: Image.asset(controller.isVisible.value
                                  ? "assets/icons/eye-off.png"
                                  : "assets/icons/password_icon.png")),
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      UElevatedButton(
                          btnTitle: "Delete",
                          loading: controller.loading.value,
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              controller.showIndicator();
                              repoController
                                  .reAuthenticateAndDelete(
                                      controller.emailDeleteController.text,
                                      controller.passwordDeleteController.text)
                                  .then((onValue) {
                                controller.hideIndicator();
                              }).onError(
                                      (FirebaseAuthException error, stack) {});
                            }
                          })
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
