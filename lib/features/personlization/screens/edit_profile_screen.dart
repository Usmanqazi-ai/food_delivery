import 'dart:io';
import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/controllers/image_picker.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/authentication/user_repository.dart';
import 'package:get/get.dart';

import '../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../authentication/controllers/text_filled_controller/text_filled_controller.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});

  ImagePickerController controller = Get.put(ImagePickerController());
  final textEditingController = TextEditingController();
  final phoneEditingController = TextEditingController();
  final emailEditingController = TextEditingController();
  final bioEditingController = TextEditingController();
  final userRepoController = Get.put(UserRepository());
  final _formKey = GlobalKey<FormState>();
  final controllerText = Get.put(UTextFilledController());

  @override
  Widget build(BuildContext context) {
    textEditingController.text = userRepoController.currentUser.value;
    phoneEditingController.text = userRepoController.phoneNumCurrentUser.value;
    emailEditingController.text = userRepoController.emailCurrentUser.value;
    bioEditingController.text = userRepoController.bioCurrentUser.value;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const UCustomAppBar(
                showBackArrow: true,
                leadingIcon: "",
                title: Text("Edit Profile"),
              ),
              Obx(
                () => Center(
                  child: Stack(children: [
                    SizedBox(
                        height: 130,
                        width: 130,
                        child: CircleAvatar(
                          backgroundImage: controller.imagePath.isNotEmpty
                              ? FileImage(File(controller.imagePath.toString()))
                              : null,
                        )),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: IconButton(
                          style: IconButton.styleFrom(
                              backgroundColor: Colors.orange),
                          color: Colors.orange,
                          onPressed: () {
                            controller.getImage();
                          },
                          icon: Image.asset("assets/icons/edit_icon.png")),
                    )
                  ]),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Full Name",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: UTextFilled(
                  hint: "Name",
                  // initialValue: userRepoController.currentUser.value,
                  textEditingController: textEditingController,
                  validator: controllerText.validateText,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Email",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: UTextFilled(
                  hint: "Email",
                  readOnly: true,
                  keyBoardType: TextInputType.emailAddress,
                  textEditingController: emailEditingController,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Phone Number",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: UTextFilled(
                  hint: "408-841-0926",
                  textEditingController: phoneEditingController,
                  validator: controllerText.validateText,
                  keyBoardType: TextInputType.phone,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "BIO",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: SizedBox(
                  height: 120,
                  child: UTextFilled(
                    hint: "I Love Food",
                    textEditingController: bioEditingController,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: UElevatedButton(
                    btnTitle: "Save",
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        userRepoController
                            .updateUserDataByEmail(
                                userRepoController.emailCurrentUser.value,
                                textEditingController.text,
                                phoneEditingController.text,
                                bioEditingController.text)
                            .then((onValue) {
                          FirebaseToast().showToastMsg("Updated");
                          userRepoController.updateUserName(
                              textEditingController.text,
                              phoneEditingController.text,
                              bioEditingController.text);
                          Get.back();
                        }).onError((error, stackTrace) {
                          FirebaseToast().showToastMsg(error.toString());
                        });
                      }
                    }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
