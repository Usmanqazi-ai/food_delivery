import 'package:get/get.dart';

class USearchScreenController extends GetxController {
  static USearchScreenController get instance => Get.find();
  var searchText = ''.obs;
  var filteredList = <String>[].obs;
  var showList = false.obs;
  var labelText = "".obs;

  final allItems = ['Burger', 'Pizza', 'Wings', 'Biryani', 'Chicken Pieces'];

  void toggleListVisibility(bool isFocused) {
    showList.value = isFocused;
  }

  void updateSearch(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      toggleListVisibility(false);
    } else {
      filteredList.assignAll(
        allItems
            .where((item) => item.toLowerCase().contains(query.toLowerCase())),
      );
      toggleListVisibility(true);
    }
  }

  void setText(String index) {
    labelText.value = index;
  }

  @override
  void onInit() {
    // super.onInit();
    // filteredList.assignAll(allItems);
  }
}
