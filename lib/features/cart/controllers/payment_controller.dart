import 'package:get/get.dart';

class PaymentController extends GetxController {
  static PaymentController get instance => Get.find();

  List<Map<String, dynamic>> cardList = [
    {"title": "cash", 'icon': 'assets/icons/cash_icon.png'},
    {"title": "Visa", 'icon': "assets/icons/visa_image.png"},
    {"title": "Master Card", 'icon': 'assets/icons/master_card_img.png'},
    {"title": "Pay Pal", 'icon': "assets/icons/paypal_icon.png"},
    {"title": "Pay PAl", 'icon': "assets/icons/paypal_icon.png"},
  ];

  var selectedButton = 0.obs;
  var selectedCard = 0.obs;

  void onPressed(int index) {
    selectedButton.value = index;
  }

  void onCardPressed(int index) {
    selectedCard.value = index;
  }
}
