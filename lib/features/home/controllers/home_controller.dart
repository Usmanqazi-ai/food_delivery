import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/animation.dart';
import 'package:get/get.dart';

class UHomeController extends GetxController {
  static UHomeController get instance => Get.find();
  var onTap = false.obs;
  String selectedCatId = '';
  String price = "";
  String name = "";
  String catName = "";
  var isVisible = true.obs;
  var userName = "No name".obs;
  CollectionReference collectionItemReference =
      FirebaseFirestore.instance.collection("items");
  CollectionReference collectionReference =
      FirebaseFirestore.instance.collection("Categories");

  final db = FirebaseFirestore.instance;
  late Stream<QuerySnapshot> streamCat;
  late Stream<QuerySnapshot> streamItems;
  Stream<QuerySnapshot> stItems =
      FirebaseFirestore.instance.collection('items').snapshots();
  Stream<QuerySnapshot> stCat =
      FirebaseFirestore.instance.collection('Categories').snapshots();

  void onPressed(String catId) {
    onTap.value = true;
    isVisible.value = false;
    selectedCatId = catId;
    getFilteredData(catId);
    print("catID :$catId");
  }

  Future<void> getFilteredData(String catId) async {
    // Stream<QuerySnapshot> stCat = FirebaseFirestore.instance
    //     .collection('Categories')
    //     .where('catId', isEqualTo: catId)
    //     .snapshots();
    //
    // List<QueryDocumentSnapshot> listQueryDocCat = stCat.docs;
    // price = userDoc["price"];
    // catName = userDoc["catName"];
    // name = userDoc["itemName"];
  }

  @override
  void onInit() {
    streamCat = collectionReference.snapshots();
    streamItems = collectionItemReference.snapshots();
    super.onInit();
  }
}
