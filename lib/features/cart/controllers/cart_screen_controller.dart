
import 'package:get/get.dart';

class CartController extends GetxController {
  static CartController get instance => Get.find();

  var addCart = 0.obs;
  var isVisible = false.obs;

  void onIncrement() {
    addCart++;
  }

  void onClickBtn() {
    isVisible.value = true;
  }

  void onDecrement() {
    if (addCart.value == 0) {
      addCart.value = 0;
    } else {
      addCart--;
    }
  }
}
