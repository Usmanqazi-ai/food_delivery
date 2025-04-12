import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FirebaseToast {
  void showToastMsg(String massage) {
    Fluttertoast.showToast(
        msg: massage,
        backgroundColor: Colors.orange,
        textColor: Colors.white,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        fontSize: 16,
        timeInSecForIosWeb: 3);
  }
}
