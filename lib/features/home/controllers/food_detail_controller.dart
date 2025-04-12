import 'package:get/get.dart';

class FoodDetailController extends GetxController {
  static FoodDetailController get instance => Get.find();

  final List<String> sizes = [
    '10"',
    '14"',
    '16"',
  ];
  var selectedButton = 0.obs;

  void onPressed(int index) {
    selectedButton.value = index;
  }
}
