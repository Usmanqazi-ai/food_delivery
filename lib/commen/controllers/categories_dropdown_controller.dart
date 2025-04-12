import 'package:get/get.dart';

import '../firebase_services.dart';

class DropdownController extends GetxController {
  DropdownController get instance => Get.find();
  var items = <Map<String, dynamic>>[].obs;
  var selectedItem = RxnString();
  var selectedCatId = RxnString();

  @override
  void onInit() {
    fetchItems();
    super.onInit();
  }

  void fetchItems() async {
    var fetchedItems = await FirestoreService().fetchDropdownItems();
    items.value = fetchedItems;

    items.refresh();
  }

  void setCatId(String value) {
    print("Selected CatId Value: $value");
    selectedCatId.value = value;
  }
}
