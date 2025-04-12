import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/commen/services/notification_services.dart';
import 'package:food_delivery/features/authentication/model/user_model.dart';
import 'package:food_delivery/features/authentication/user_repository.dart';
import 'package:get/get.dart';

import '../../../../Commen/widgets/elevated_button.dart';
import '../../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../controllers/text_filled_controller/text_filled_controller.dart';
import '../sign_in_screens/widgets/auth_screens_header.dart';

class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  NotificationServices notifiService = NotificationServices();

  late String token;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    notifiService.getToken().then((value) {
      token = value.toString();
    });
  }

  final controller = Get.put(UTextFilledController());

  final controller1 = Get.put(UTextFilledController());

  final _formKey = GlobalKey<FormState>();

  final userRepo = Get.put(UserRepository());

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UAuthHeader(
              title: 'Sign Up',
              subtitle: 'Please sign up to get started',
              isBackButtonVisible: true,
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
                        child: Text("NAME",
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.bold)),
                      ),
                      UTextFilled(
                        hint: 'John',
                        textEditingController: controller.nameSignUpController,
                        validator: controller.validateText,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("EMAIL",
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.bold)),
                      ),
                      UTextFilled(
                        hint: 'qwert123@gmail.com',
                        textEditingController: controller.emailSignUpController,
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
                              controller.passwordSignUpController,
                          validator: controller.validatePassword,
                          isPassword: controller1.isVisible.value,
                          endIcon: IconButton(
                              onPressed: controller1.isPasswordVisible,
                              icon: Image.asset(controller.isVisible.value
                                  ? "assets/icons/eye-off.png"
                                  : "assets/icons/password_icon.png")),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          "RE-TYPE PASSWORD",
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Obx(
                        () => UTextFilled(
                          hint: 'Password',
                          textEditingController:
                              controller.passwordReSignUpController,
                          validator: controller.validateRePassword,
                          isPassword: controller.isVisible2.value,
                          endIcon: IconButton(
                              onPressed: controller.isPasswordVisible2,
                              icon: Image.asset(controller.isVisible2.value
                                  ? "assets/icons/eye-off.png"
                                  : "assets/icons/password_icon.png")),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Obx(
                        () => UElevatedButton(
                          btnTitle: 'Sign Up',
                          loading: controller.loading.value,
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              controller.showIndicator();

                              final user = UserModel(
                                  deviceToken: token,
                                  name: controller.nameSignUpController.text
                                      .trim(),
                                  email: controller.emailSignUpController.text
                                      .trim(),
                                  password: controller
                                      .passwordSignUpController.text
                                      .trim());

                              _firebaseAuth
                                  .createUserWithEmailAndPassword(
                                      email: controller
                                          .emailSignUpController.text
                                          .trim()
                                          .toString(),
                                      password: controller
                                          .passwordSignUpController.text
                                          .trim()
                                          .toString())
                                  .then((onValue) {
                                // FirebaseToast().showToastMsg("User Account Created");
                                createUserFireBase(user);
                                controller.hideIndicator();

                                Get.back();
                              }).onError((FirebaseAuthException error,
                                      stackTrace) {
                                controller.hideIndicator();
                                switch (error.code) {
                                  case ("invalid-email"):
                                    FirebaseToast().showToastMsg(
                                        " please input valid Email");
                                    break;
                                  case ("weak-password"):
                                    FirebaseToast().showToastMsg(
                                        " password is week, should be at least 6 digits");
                                    break;
                                  case ("email-already-in-use"):
                                    FirebaseToast().showToastMsg(
                                        "Email already used. Go to login page.");
                                    break;
                                  case ("account-exists-with-different-credential"):
                                    FirebaseToast()
                                        .showToastMsg(" wrong credential");
                                    break;
                                  default:
                                    FirebaseToast()
                                        .showToastMsg(error.toString());
                                }
                              });
                            } else {
                              controller.hideIndicator();
                            }
                          },
                        ),
                      ),
                    ],
                  )),
            ),
            const SizedBox(
              height: 15,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> createUserFireBase(UserModel user) async {
    await userRepo.createUser(user);
  }
}
