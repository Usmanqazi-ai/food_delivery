import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/categories_repositories/categories_repositories.dart';
import 'package:food_delivery/commen/models/items_model.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/commen/widgets/dropdowns/categories_dropdowns.dart';
import 'package:food_delivery/commen/widgets/text_filleds/text_fileds.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../commen/controllers/categories_dropdown_controller.dart';
import '../../authentication/controllers/text_filled_controller/text_filled_controller.dart';

class AddItemsScreen extends StatefulWidget {
  AddItemsScreen({super.key});

  @override
  State<AddItemsScreen> createState() => _AddItemsScreenState();
}

class _AddItemsScreenState extends State<AddItemsScreen> {
  TextEditingController itemNameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  final dropDownController = Get.put(DropdownController(), permanent: true);

  TextEditingController categoriesController = TextEditingController();

  final controller = Get.put(UTextFilledController());

  final _formKey = GlobalKey<FormState>();
  final categoriesRepositories = Get.put(CategoriesRepositories());
  DocumentReference docRef =
      FirebaseFirestore.instance.collection('Categories').doc("id");
  dynamic argumentData = Get.arguments;
  bool fromEdit = false;
  String selectedValue = "";
  String itemId = "";

  @override
  void initState() {
    dropDownController.fetchItems();
    if (argumentData != null) {
      fromEdit = argumentData[0]['first'] ?? false;
      itemNameController.text = argumentData[1]['second'] ?? "";
      priceController.text = argumentData[1]['third'] ?? "";
      selectedValue = argumentData[1]['forth'] ?? "selectedValue";
      itemId = argumentData[1]["id"] ?? "NoItemId";
      dropDownController.selectedCatId.value =
          argumentData[1]["catId"] ?? "NoCatId";
    } else
      // print(argumentData[0]['first']);

      // print(argumentData[1]['second']);
      // print(argumentData[1]['third']);
      // print(argumentData[1]['forth']);
      super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UCustomAppBar(
        showBackArrow: true,
        leadingIcon: "",
        title: fromEdit ? Text("Edit Item") : Text("Add Item"),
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
                  Text("Item Name"),
                  SizedBox(
                    height: 10,
                  ),
                  UTextFilled(
                    hint: 'Item Name',
                    validator: controller.validateText,
                    textEditingController: itemNameController,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("Categories"),
                  SizedBox(
                    height: 10,
                  ),
                  CategoriesDropdowns(
                    selectedValue: selectedValue,
                    fromEdit: fromEdit,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("Price"),
                  SizedBox(
                    height: 10,
                  ),
                  UTextFilled(
                    prefixText: 'Rs. ',
                    keyBoardType: TextInputType.number,
                    textEditingController: priceController,
                    validator: controller.validateText,
                    hint: 'Rs.',
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Obx(
                    () => UElevatedButton(
                        btnTitle: fromEdit ? "Edit" : "Add",
                        loading: controller.loadingCategorie.value,
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            controller.showIndicator();
                            final addCat = ItemsModel(
                                itemName: itemNameController.text.trim(),
                                catId:
                                    dropDownController.selectedCatId.toString(),
                                catName: dropDownController.selectedItem.value
                                    .toString(),
                                price: priceController.text.trim());
                            log("cat id ${dropDownController.selectedCatId.toString()}");
                            log("Item Id$itemId");
                            fromEdit
                                ? categoriesRepositories.updateItems(
                                    itemId,
                                    dropDownController.selectedCatId.toString(),
                                    itemNameController.text.trim(),
                                    dropDownController.selectedItem.value,
                                    priceController.text.trim())
                                : createCatList(addCat);
                            controller.hideIndicator();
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

  Future<void> createCatList(ItemsModel catModel) async {
    await categoriesRepositories.createItemsList(catModel);
  }
}
