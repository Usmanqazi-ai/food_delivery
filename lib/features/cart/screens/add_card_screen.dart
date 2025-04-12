import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/commen/widgets/text_filleds/text_fileds.dart';
import 'package:food_delivery/features/authentication/controllers/text_filled_controller/text_filled_controller.dart';
import 'package:get/get.dart';

import '../../../utils/constants/colors/UColors.dart';

class AddCardScreen extends StatelessWidget {
  AddCardScreen({super.key});
  final controller = Get.put(UTextFilledController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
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
                backIcon: "assets/icons/cross_sign.png",
                title: Text("Add Card"),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Card Holder Name",
                  style: TextStyle(color: Color(0xffA0A5BA), fontSize: 14),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: UTextFilled(
                  hint: "Name",
                  validator: controller.validateText,
                  textEditingController: controller.nameController,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  "Card NUMBER",
                  style: TextStyle(color: Color(0xffA0A5BA), fontSize: 14),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                child: UTextFilled(
                  hint: "Number",
                  textEditingController: controller.cardController,
                  keyBoardType: TextInputType.number,
                  validator: controller.validateCardNum,
                ),
              ),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 24.0, top: 10),
                        child: Text(
                          "Expire Date",
                          style:
                              TextStyle(color: Color(0xffA0A5BA), fontSize: 14),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 24.0, top: 10),
                        child: Container(
                          padding: const EdgeInsets.only(
                              top: 6, right: 10, left: 10, bottom: 6),
                          width: 150,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: UColors.textFilled,
                          ),
                          child: TextFormField(
                            validator: controller.validateExpireDate,
                            onTap: () => controller.datePicker(context),
                            readOnly: true,
                            controller: controller.dateController,
                            cursorColor: Colors.black,
                            style: const TextStyle(fontSize: 16),
                            decoration: const InputDecoration(
                                hintText: "mm/yyyy",
                                hintStyle: TextStyle(color: Colors.black45),
                                border: InputBorder.none),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 24.0, top: 10),
                        child: Text(
                          "CVC",
                          style:
                              TextStyle(color: Color(0xffA0A5BA), fontSize: 14),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 24.0, top: 10),
                        child: UTextFilled(
                          keyBoardType: TextInputType.number,
                          hint: "***",
                          textEditingController: controller.cvcController,
                          validator: controller.validateCardCVC,
                          width: 150,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
        child: UElevatedButton(
            btnTitle: "ADD & MAKE PAYMENT",
            onPressed: () {
              if (_formKey.currentState?.validate() ?? false) {
                Get.back(result: "${controller.cardController.text} ");
              }
            }),
      ),
    );
  }
}
