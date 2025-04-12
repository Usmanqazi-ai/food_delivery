import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../commen/widgets/bottom_sheets/map_bottom_sheet.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key});

  static const CameraPosition initPosition =
      CameraPosition(target: LatLng(37.427961, -122.08754), zoom: 14);

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {
  late GoogleMapController googleMapController;
  Set<Marker> marker = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(children: [
        GoogleMap(
          markers: marker,
          onMapCreated: (GoogleMapController controller) {
            googleMapController = controller;
          },
          initialCameraPosition: TrackOrderScreen.initPosition,
          myLocationButtonEnabled: true,
        ),
        const SizedBox(
            height: 150,
            child: UCustomAppBar(
              showBackArrow: true,
              title: Text("Track Order"),
              leadingIcon: "",
              backGroundColor: Colors.transparent,
              leadingIconBgColor: Colors.black,
              backIcon: 'assets/icons/back_icon_white.png',
            )),
        const MapBottomSheet(),
      ]),
    );
  }

  @override
  void initState() {
    madeUpFun();

    super.initState();
  }

  void madeUpFun() async {
    Position position = await currentPosition();
    googleMapController.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(
            zoom: 14, target: LatLng(position.latitude, position.longitude))));
    marker.clear();
    marker.add(Marker(
        markerId: const MarkerId(
          "My Position",
        ),
        position: LatLng(position.latitude, position.longitude)));
    setState(() {});
  }

  Future<Position> currentPosition() async {
    bool servicesEnable;
    LocationPermission permission;

    servicesEnable = await Geolocator.isLocationServiceEnabled();
    if (!servicesEnable) {
      return Future.error("Location Service is Disable");
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location Permission denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error("Location Permission denied permanently");
    }
    Position position = await Geolocator.getCurrentPosition();
    return position;
  }
}
