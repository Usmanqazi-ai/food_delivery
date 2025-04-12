import 'package:flutter/material.dart';
import 'package:food_delivery/commen/categories_repositories/categories_repositories.dart';
import 'package:food_delivery/commen/models/categories_model.dart';
import 'package:food_delivery/commen/models/items_model.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../Commen/widgets/elevated_button.dart';
import '../../../commen/widgets/custom_app_bar/custom_app_bar.dart';
import '../../../commen/widgets/text_filleds/text_fileds.dart';
import '../../authentication/controllers/text_filled_controller/text_filled_controller.dart';
import '../../authentication/screens/splash_screen.dart';

class AddCategoriesScreen extends StatelessWidget {
  AddCategoriesScreen({super.key});

  final controller = Get.put(UTextFilledController());
  TextEditingController textEditingController = TextEditingController();
  final categoriesRepositories = Get.put(CategoriesRepositories());

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UCustomAppBar(
        showBackArrow: true,
        leadingIcon: "",
        title: Text("Add Category"),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Category Name"),
                  SizedBox(
                    height: 10,
                  ),
                  UTextFilled(
                    hint: 'Category Name',
                    validator: controller.validateText,
                    textEditingController: textEditingController,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Obx(
                    () => UElevatedButton(
                        btnTitle: "Add",
                        loading: controller.loadingCategorie.value,
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            final addCat = CategoriesModelModel(
                              itemName: textEditingController.text.trim(),
                            );
                            createCatList(addCat);
                          }
                        }),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> createCatList(CategoriesModelModel catModel) async {
    await categoriesRepositories.createCategoriesList(catModel);
  }
}
