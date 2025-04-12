import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../utils/constants/colors/UColors.dart';
import '../../controllers/categories_dropdown_controller.dart';

class CategoriesDropdowns extends StatefulWidget {
  CategoriesDropdowns({
    super.key,
    required this.selectedValue,
    required this.fromEdit,
  });

  bool fromEdit;

  String selectedValue;

  @override
  State<CategoriesDropdowns> createState() => _CategoriesDropdownsState();
}

class _CategoriesDropdownsState extends State<CategoriesDropdowns> {
  final DropdownController controller = Get.find();

  final db = FirebaseFirestore.instance;
  @override
  void initState() {
    if (widget.fromEdit) {
      controller.selectedItem.value = widget.selectedValue;
    } else {
      controller.selectedItem.value = null;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, right: 10, left: 10, bottom: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: UColors.textFilled,
      ),
      child: Obx(() {
        if (controller.items.isEmpty) {
          return CircularProgressIndicator();
        }

        return DropdownButton<String>(
          value: widget.fromEdit
              ? widget.selectedValue
              : controller.selectedItem.value,
          hint: Text("Select an item"),
          items: controller.items.map((item) {
            return DropdownMenuItem<String>(
              value: item['item Name'], // Display Name
              child: Text(item['item Name']!), // Show Name
            );
          }).toList(),
          isExpanded: true,
          onChanged: (value) {
            if (value != null) {
              var selectedMap = controller.items
                  .firstWhere((item) => item['item Name'] == value);
              setState(() {
                widget.selectedValue = value;
              });
              controller.selectedItem.value = selectedMap['item Name'];
              controller.selectedCatId.value = selectedMap['id'];

              // Store selected ID
            }
          },
        );
      }),
    );
  }
}
