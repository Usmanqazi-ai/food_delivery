import 'package:flutter/material.dart';

class ItemsModel {
  final String? id;
  final String itemName;
  final String price;
  final String catId;
  final String catName;

  ItemsModel(
      {this.id,
      required this.catId,
      required this.itemName,
      required this.catName,
      required this.price});

  toJason(id) {
    return {
      "id": id,
      "itemName": itemName,
      "catName": catName,
      "catId": catId,
      "price": price,
    };
  }
}
