import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../commen/widgets/custom_shapes/curved_edges.dart';

class UAuthHeader extends StatelessWidget {
  const UAuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.isBackButtonVisible = false,
  });

  final String title, subtitle;
  final bool isBackButtonVisible;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: UCustomCurve(),
      child: Container(
        color: Colors.black,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: 300,
          width: 400,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Positioned(
                top: 50,
                left: 25,
                child: Visibility(
                  visible: isBackButtonVisible,
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(100)),
                    child: IconButton(
                        onPressed: () => Get.back(),
                        icon: const Image(
                            width: 20,
                            height: 20,
                            image: AssetImage('assets/images/back_arrow.png'))),
                  ),
                ),
              ),
              Positioned(
                bottom: 80,
                child: Text(
                  title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Positioned(
                bottom: 60,
                child: Text(
                  subtitle,
                  style: const TextStyle(fontSize: 16, color: Colors.white60),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
