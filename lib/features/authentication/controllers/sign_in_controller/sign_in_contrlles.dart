import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../user_repository.dart';

class USignInController extends GetxController {
  static USignInController get instance => Get.find();
  var isChecked = false.obs;
  final _auth = FirebaseAuth.instance;

  final userRepo = Get.put(UserRepository());
  void isCheckBox() {
    isChecked.value = !isChecked.value;
  }

  void validateCheckBox() {
    if (isChecked.value == false) {}
  }

  // getUserData() {
  //   final email = _auth.currentUser?.email;
  //   if (email != null) {
  //     return userRepo.getUserDetails(email);
  //   }
  // }
}
