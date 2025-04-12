import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/controllers/filter_diloge_controller.dart';
import 'package:get/get.dart';

class UFillterDialog extends StatelessWidget {
  UFillterDialog({super.key});

  final UFilterDilogeController controller = Get.put(UFilterDilogeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      "Filter your search",
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: const Color(0xFFECF0F4)),
                      child: IconButton(
                          onPressed: () => Get.back(),
                          icon: Image.asset(
                            "assets/icons/cross_sign.png",
                          )),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text("OFFERS", style: TextStyle(fontSize: 13)),
                Wrap(
                    runSpacing: 10,
                    spacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: List.generate(
                        controller.chipTitles.length,
                        (index) => Obx(() => UFilterChip(
                            index,
                            controller.chipTitles,
                            controller.selectedOfferChip.value,
                            (i) => controller.USelectOfferChip(i))))),
                const SizedBox(
                  height: 10,
                ),
                const Text("DELIVER TIME", style: TextStyle(fontSize: 13)),
                Wrap(
                    runSpacing: 10,
                    spacing: 10,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: List.generate(
                        controller.chipTime.length,
                        (index) => Obx(() => UFilterChip(
                            index,
                            controller.chipTime,
                            controller.selectedTimeChip.value,
                            (i) => controller.USelectTimeChip(i))))),
                const SizedBox(
                  height: 10,
                ),
                const Text("PRICING", style: TextStyle(fontSize: 13)),
                Wrap(
                    runSpacing: 10,
                    spacing: 10,
                    children: List.generate(
                        controller.chipPrice.length,
                        (index) => Obx(() => UCirculerFilterChip(
                            index,
                            controller.chipPrice,
                            controller.selectedPriceChip.value,
                            (i) => controller.USelectPriceChip(i))))),
                const SizedBox(
                  height: 10,
                ),
                const Text("RATING", style: TextStyle(fontSize: 13)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                      5,
                      (index) => Obx(() => UCirculerRatingBar(
                          index,
                          controller.currentRating.value,
                          (i) => controller.UUpdateRating(i)))),
                ),
                const SizedBox(
                  height: 15,
                ),
                UElevatedButton(btnTitle: 'FILTER', onPressed: () {})
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget UFilterChip(
    int index,
    List<String> title,
    int selectedIndex,
    Function(int) onSelected,
  ) {
    return FilterChip(
      selected: selectedIndex == index,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      label: Text(
        title[index],
        style: TextStyle(
          fontSize: 16,
          color: selectedIndex == index ? Colors.white : Colors.black,
        ),
      ),
      backgroundColor: Colors.white,
      showCheckmark: false,
      side: const BorderSide(color: Color(0xffEDEDED)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onSelected: (isSelected) {
        onSelected(index);
      },
      selectedColor: Colors.orange,
    );
  }

  Widget UCirculerFilterChip(
    int index,
    List<String> title,
    int selectedIndex,
    Function(int) onSelected,
  ) {
    return FilterChip(
      selected: selectedIndex == index,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      label: Text(
        title[index],
        style: TextStyle(
          fontSize: 16,
          color: selectedIndex == index ? Colors.white : Colors.black,
        ),
      ),
      backgroundColor: Colors.white,
      showCheckmark: false,
      side: const BorderSide(color: Color(0xffEDEDED)),
      shape: const CircleBorder(),
      onSelected: (isSelected) {
        onSelected(index);
      },
      selectedColor: Colors.orange,
    );
  }

  Widget UCirculerRatingBar(
    int index,
    int selectedIndex,
    Function(int) onSelected,
  ) {
    return FilterChip(
      selected: selectedIndex == index,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      label: Image.asset(selectedIndex == index || selectedIndex >= index
          ? "assets/icons/star_filled.png"
          : "assets/icons/star_grey.png"),
      backgroundColor: Colors.white,
      showCheckmark: false,
      side: const BorderSide(color: Color(0xffEDEDED)),
      selectedColor: Colors.transparent,
      shape: const CircleBorder(),
      onSelected: (isSelected) {
        onSelected(index);
      },
    );
  }
}
