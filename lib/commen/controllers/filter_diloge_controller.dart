import 'package:get/get.dart';

class UFilterDilogeController extends GetxController {
  static UFilterDilogeController get instance => Get.find();

  final List<String> chipTitles = [
    'Delivery',
    'Pick up',
    'PickUp',
    'Online payment available',
  ];
  final List<String> chipPrice = [
    '\$',
    '\$\$',
    '\$\$\$',
  ];
  final List<String> chipTime = [
    '10 min-15 min',
    '15 min',
    '20 min',
  ];
  var selectedOfferChip = 0.obs;
  var selectedTimeChip = 0.obs;
  var selectedPriceChip = 0.obs;
  var selectedAddressChip = 2.obs;
  var currentRating = 0.obs;

  void USelectOfferChip(int index) {
    selectedOfferChip.value = index;
  }

  void UUpdateRating(int index) {
    currentRating.value = index;
  }

  void USelectTimeChip(int index) {
    selectedTimeChip.value = index;
  }

  void USelectPriceChip(int index) {
    selectedPriceChip.value = index;
  }

  void USelectAddressChip(int index) {
    selectedAddressChip.value = index;
  }
}
