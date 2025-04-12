import 'package:flutter/material.dart';
import 'package:food_delivery/Commen/widgets/elevated_button.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/utils/constants/colors/UColors.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../commen/controllers/filter_diloge_controller.dart';
import '../../../../commen/widgets/text_filleds/text_fileds.dart';

class AddNewAddressScreen extends StatefulWidget {
  const AddNewAddressScreen({super.key});

  @override
  State<AddNewAddressScreen> createState() => _AddNewAddressScreenState();
}

class _AddNewAddressScreenState extends State<AddNewAddressScreen> {
  UFilterDilogeController controller = Get.put(UFilterDilogeController());
  var myAddress;
  var myStreet;
  var myPostelCode;

  void madeUpFun() async {
    Position position = await Geolocator.getCurrentPosition();

    googleMapController.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
            zoom: 14, target: LatLng(position.latitude, position.longitude))));
    marker.clear();
    marker.add(Marker(
        markerId: const MarkerId(
          "My Position",
        ),
        position: LatLng(position.latitude, position.longitude)));

    List<Placemark> placeMarks =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    Placemark place = placeMarks[0];
    myAddress =
        " ${place.locality}, ${place.administrativeArea}, ${place.country}";
    myPostelCode = "${place.postalCode}";
    myStreet = "${place.street}";

    setState(() {});
  }

  late String title;

  late String address;

  late String street;

  late String postelCode;
  Set<Marker> marker = {};
  late GoogleMapController googleMapController;
  @override
  Widget build(BuildContext context) {
    final List<String> addressTitle = ['Work', 'Home', 'Others'];
    final List<Map<String, dynamic>>? arguments = Get.arguments ?? [];
    if (arguments!.isNotEmpty) {
      title = arguments[0]["title"];
      address = arguments[0]["address"];
      street = arguments[0]["street"];
      postelCode = arguments[0]["postelCode"];
      controller.selectedAddressChip.value = addressTitle.indexOf(title);
    } else {
      title = "";
      address = myAddress ?? "";
      street = myStreet ?? "";
      postelCode = myPostelCode ?? "";
      controller.selectedAddressChip.value = 0;
    }
    final TextEditingController addressController =
        TextEditingController(text: address);
    final TextEditingController postelCodeController =
        TextEditingController(text: postelCode);
    final TextEditingController streetController =
        TextEditingController(text: street);
    final TextEditingController apartmentController = TextEditingController();
    const CameraPosition initPosition =
        CameraPosition(target: LatLng(37.427961, -122.08754), zoom: 14);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(children: [
              SizedBox(
                height: 310,
                child: GoogleMap(
                  markers: marker,
                  onMapCreated: (GoogleMapController controller) {
                    googleMapController = controller;
                  },
                  initialCameraPosition: initPosition,
                  myLocationButtonEnabled: true,
                ),
              ),
              const UCustomAppBar(
                showBackArrow: true,
                leadingIcon: "",
                backIcon: "assets/icons/back_icon_white.png",
                leadingIconBgColor: Colors.black,
                backGroundColor: Colors.transparent,
              ),
            ]),
            const SizedBox(
              height: 20,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "ADDRESS",
                style: TextStyle(fontSize: 14),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: UTextFilled(
                hint: "address",
                textEditingController: addressController,
                startIcon: Image.asset(
                    width: 1, height: 1, "assets/icons/location_icon.png"),
              ),
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 24.0, top: 10),
                      child: Text(
                        "STREET",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 24.0, top: 10),
                      child: Container(
                        padding: const EdgeInsets.only(
                            top: 6, right: 10, left: 10, bottom: 6),
                        width: 150,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: UColors.textFilled,
                        ),
                        child: TextFormField(
                          cursorColor: Colors.black,
                          controller: streetController,
                          style: const TextStyle(fontSize: 16),
                          decoration: const InputDecoration(
                              hintText: "Street",
                              hintStyle: TextStyle(color: Colors.black45),
                              border: InputBorder.none),
                        ),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 24.0, top: 10),
                      child: Text(
                        "POST CODE",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 24.0, top: 10),
                      child: UTextFilled(
                        keyBoardType: TextInputType.number,
                        textEditingController: postelCodeController,
                        hint: "000000",
                        width: 150,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "APARTMENT",
                style: TextStyle(fontSize: 14),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
              child: UTextFilled(
                hint: "345",
                textEditingController: apartmentController,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Label As",
                style: TextStyle(fontSize: 14),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                    itemCount: addressTitle.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, index) {
                      return Obx(
                        () => Row(
                          children: [
                            AddressFilterChip(
                              addressTitle: addressTitle,
                              index: index,
                              selectedIndex:
                                  controller.selectedAddressChip.value,
                              onSelected: (i) {
                                controller.USelectAddressChip(i);
                              },
                            ),
                            const SizedBox(
                              width: 20,
                            )
                          ],
                        ),
                      );
                    }),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24, bottom: 15),
        child: UElevatedButton(btnTitle: "SAVE LOCATION", onPressed: () {}),
      ),
    );
  }

  @override
  void initState() {
    madeUpFun();

    super.initState();
  }
}

class AddressFilterChip extends StatelessWidget {
  const AddressFilterChip({
    super.key,
    required this.addressTitle,
    required this.index,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> addressTitle;
  final int index;
  final int selectedIndex;
  final Function(int) onSelected;

  @override
  Widget build(BuildContext context) {
    return FilterChip(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        backgroundColor: UColors.textFilled,
        showCheckmark: false,
        selected: selectedIndex == index,
        selectedColor: Colors.orange,
        side: const BorderSide(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        label: Text(
          addressTitle[index],
          style: TextStyle(
            fontSize: 16,
            color: selectedIndex == index ? Colors.white : Colors.black,
          ),
        ),
        onSelected: (isSelected) {
          onSelected(index);
        });
  }
}
