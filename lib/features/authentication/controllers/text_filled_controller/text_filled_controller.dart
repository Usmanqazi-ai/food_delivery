import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UTextFilledController extends GetxController {
  static UTextFilledController get instance => Get.find();

  var isVisible = false.obs;
  var isVisible2 = false.obs;
  final loading = false.obs;
  final loadingCategorie = false.obs;
  final loadingDeletePage = false.obs;
  var selectedDate = Rx<DateTime?>(null);
  late TextEditingController dateController = TextEditingController();

  final TextEditingController cardController = TextEditingController();
  final nameController = TextEditingController();
  final cvcController = TextEditingController();
  final emailController = TextEditingController();
  final emailDeleteController = TextEditingController();
  final nameSignUpController = TextEditingController();
  final passwordSignUpController = TextEditingController();
  final emailSignUpController = TextEditingController();
  final passwordReSignUpController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordDeleteController = TextEditingController();
  var text = ''.obs;
  void datePicker(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      selectedDate.value = date;
      String formattedDate = DateFormat('MM/yyyy').format(date);
      dateController.text = formattedDate;
      // Set the TextField text
    }
  }

  String? validateText(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    }
    return null;
  }

  String? validateRePassword(String? value) {
    if (value == null ||
        value.isEmpty ||
        value != passwordSignUpController.text) {
      return "passwords don't match";
    }
    return null;
  }

  String? validateExpireDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'please enter valid date';
    }
    return null;
  }

  String? validateCardNum(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    } else if (value.toString().length < 13 || value.toString().length > 13) {
      return 'Please enter valid card number';
    }
    return null;
  }

  String? validateCardCVC(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter valid CVC';
    } else if (value.toString().length < 3 || value.toString().length > 3) {
      return 'Please enter valid CVC';
    }
    return null;
  }

  void updateText(String newText) {
    text.value = newText;
  }

  void isPasswordVisible() {
    isVisible.value = !isVisible.value;
  }

  void isPasswordVisible2() {
    isVisible2.value = !isVisible2.value;
  }

  void showIndicator() {
    loading.value = true;
    loadingCategorie.value = true;
    loadingDeletePage.value = true;
  }

  void hideIndicator() {
    loading.value = false;
    loadingCategorie.value = false;
    loadingDeletePage.value = false;
  }
}
