import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/features/authentication/controllers/sign_in_controller/sign_in_contrlles.dart';
import 'package:food_delivery/features/authentication/controllers/text_filled_controller/text_filled_controller.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/widgets/auth_screens_header.dart';
import 'package:food_delivery/features/authentication/screens/sign_in_screens/widgets/social_buttons.dart';
import 'package:food_delivery/features/authentication/screens/sign_up_screen/sign_up_screen.dart';
import 'package:food_delivery/features/home/screens/home_screen.dart';
import 'package:food_delivery/utils/constants/colors/UColors.dart';
import 'package:get/get.dart';

import '../../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../../home/controllers/home_controller.dart';
import '../../controllers/firebase_controller.dart';
import '../../user_repository.dart';
import '../forgot_password/forgot_password.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  final controller = Get.put(UTextFilledController());

  final controller2 = Get.put(USignInController());

  final controller3 = Get.put(UHomeController());

  final userRepo = Get.put(UserRepository());

  final _formKey = GlobalKey<FormState>();
  final authController = Get.put(AuthController());

  final _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UAuthHeader(
              title: 'Log In',
              subtitle: 'Please sign in to your existing account',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Form(
                  key: _formKey,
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
                        textEditingController: controller.emailController,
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
                          textEditingController: controller.passwordController,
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
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Obx(() => Checkbox(
                              value: controller2.isChecked.value,
                              onChanged: (value) {
                                controller2.isCheckBox();
                              })),
                          const Text("Remember me"),
                          Spacer(),
                          TextButton(
                              onPressed: () =>
                                  Get.to(() => const ForgotPassword()),
                              child: const Text(
                                'Forgot Password',
                                style: TextStyle(color: UColors.primary),
                              )),
                        ],
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Obx(
                        () => UElevatedButton(
                          btnTitle: 'Log In',
                          loading: controller.loadingDeletePage.value,
                          onPressed: () => {
                            if (_formKey.currentState?.validate() ?? false)
                              {
                                controller.showIndicator(),
                                _auth
                                    .signInWithEmailAndPassword(
                                        email: controller.emailController.text
                                            .trim()
                                            .toString(),
                                        password: controller
                                            .passwordController.text
                                            .trim()
                                            .toString())
                                    .then((onValue) {
                                  controller.hideIndicator();
                                  Get.offAll(HomeScreen());
                                }).onError((FirebaseAuthException error,
                                        stackTrace) {
                                  controller.hideIndicator();
                                  switch (error.code) {
                                    case ("invalid-email"):
                                      FirebaseToast().showToastMsg(
                                          "Email address is invalid.");
                                      break;
                                    case ("wrong-password"):
                                      FirebaseToast().showToastMsg(
                                          "Wrong email/password combination.");
                                      break;
                                    case ("invalid-credential"):
                                      FirebaseToast().showToastMsg(
                                          " Please input valid credential");
                                      break;
                                    case ("user-not-found"):
                                      FirebaseToast().showToastMsg(
                                          "No user found with this email.");
                                      break;
                                    case ("user-disabled"):
                                      FirebaseToast()
                                          .showToastMsg("User disabled.");
                                      break;
                                    default:
                                      FirebaseToast()
                                          .showToastMsg("something went wrong");
                                  }
                                }),
                              }
                            else
                              {controller.hideIndicator()}
                          },
                        ),
                      )
                    ],
                  )),
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              children: [
                const SizedBox(
                  width: 50,
                ),
                const Text("Don`t have an account?"),
                TextButton(
                    onPressed: () => {Get.to((SignUpScreen()))},
                    child: const Text(
                      'Sign up',
                      style: TextStyle(color: UColors.primary),
                    )),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            const SizedBox(
                width: double.infinity, child: Center(child: Text("Or"))),
            const SizedBox(
              height: 10,
            ),
            const SocialButtons(),
          ],
        ),
      ),
    );
  }
}
