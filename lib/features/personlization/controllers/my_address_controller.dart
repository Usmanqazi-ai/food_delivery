import 'package:get/get.dart';

class MyAddressController extends GetxController {
  static MyAddressController get instance => Get.find();

  List<Map<String, dynamic>> list = [
    {
      "title": "Home",
      'icon': 'assets/icons/home_icon.png',
      "address": " Mesa, New Jersey ",
      "postelCode": "45463",
      "street": "2464 Royal Ln.",
    },
    {
      "title": "Work",
      'icon': "assets/icons/work_address_iocn.png",
      "address": "Mesa, New Jersey ",
      "postelCode": "62693",
      "street": "2464 Royal Ln.",
    },
  ];
  var listLength = 2.obs;

  void delete(int index) {
    list.removeAt(index);
    listLength.value = list.length;
    print("List Length $listLength");
  }
}
