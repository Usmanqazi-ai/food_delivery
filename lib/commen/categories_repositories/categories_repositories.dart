import 'dart:developer';
import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/commen/firebase_toast_msg.dart';
import 'package:food_delivery/commen/models/categories_model.dart';
import 'package:food_delivery/commen/models/items_model.dart';
import 'package:get/get.dart';

class CategoriesRepositories extends GetxController {
  CategoriesRepositories get instance => Get.find();

  final db = FirebaseFirestore.instance;

  createItemsList(ItemsModel itemsModel) async {
    log(itemsModel.catId.toString());
    // await db
    //     .collection("Categories")
    //     .add(categoriesModel.toJason())
    //     .then((onValue) {
    //   FirebaseToast().showToastMsg("Categories Added");
    //   Get.back();
    // }).onError((error, stackPos) {
    //   FirebaseToast().showToastMsg(error.toString());
    // });

    String id = DateTime.now().microsecondsSinceEpoch.toString();
    DocumentReference documentReference = db.collection("Categories").doc(id);
    await documentReference.set(itemsModel.toJason(id)).then((onValue) {
      FirebaseToast().showToastMsg("Categories Added");
      Get.back();
    }).onError((error, stackPos) {
      FirebaseToast().showToastMsg(error.toString());
    });
  }

  Future<void> updateItems(String? id, String? catId, String? itemName,
      String? catName, String? price) async {
    try {
      final CollectionReference userCollection = db.collection('Categories');
      QuerySnapshot querySnapshot =
          await userCollection.where('id', isEqualTo: id).get();
      DocumentSnapshot userDoc = querySnapshot.docs.first;

      String docId = userDoc.id;
      await userCollection.doc(docId).update({
        'catName': catName,
        'itemName': itemName,
        'price': price,
        'catId': catId
      }).then((onValue) {
        FirebaseToast().showToastMsg("Item Edit");
        Get.back();
      }).onError((error, stackPos) {
        FirebaseToast().showToastMsg(error.toString());
      });
    } catch (e) {
      print("Item Edit Error : $e");
    }
  }

  createCategoriesList(CategoriesModelModel categoriesModel) async {
    String id = DateTime.now().microsecondsSinceEpoch.toString();
    DocumentReference documentReference = db.collection("items").doc(id);
    await documentReference.set(categoriesModel.toJason(id)).then((onValue) {
      FirebaseToast().showToastMsg("Categories Added");
      Get.back();
    }).onError((error, stackPos) {
      FirebaseToast().showToastMsg(error.toString());
    });
  }

  Future deleteCategories(String id) async {
    try {
      await FirebaseFirestore.instance
          .collection("Categories")
          .doc(id)
          .delete()
          .then((onValue) {
        FirebaseToast().showToastMsg("Item Deleted");
      }).onError((error, trace) {
        FirebaseToast().showToastMsg(error.toString());
      });
    } catch (e) {
      return false;
    }
  }
}
