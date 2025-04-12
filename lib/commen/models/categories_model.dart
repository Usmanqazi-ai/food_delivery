import 'package:flutter/material.dart';

class CategoriesModelModel {
  final String? id;
  final String itemName;

  CategoriesModelModel({
    this.id,
    required this.itemName,
  });

  toJason(id) {
    return {
      "id": id,
      "item Name": itemName,
    };
  }
}
