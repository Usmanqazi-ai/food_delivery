import 'package:get/get.dart';

class BottomSheetController extends GetxController {
  static BottomSheetController get instance => Get.find();

  var addCart = 0.obs;

  void onIncrement() {
    addCart++;
  }

  void onDecrement() {
    if (addCart.value == 0) {
      addCart.value = 0;
    } else {
      addCart--;
    }
  }
}
