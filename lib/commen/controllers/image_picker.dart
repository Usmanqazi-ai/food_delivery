import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerController extends GetxController {
  static ImagePickerController get instance => Get.find();
  RxString imagePath = "".obs;

  Future getImage() async {
    Get.dialog(Dialog(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0)), //this right here
        child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
              color: const Color(0xffF0F5FA),
            ),
            height: 150,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Column(
                    children: [
                      IconButton(
                          onPressed: () async {
                            Get.back();
                            final ImagePicker picker = ImagePicker();
                            final image = await picker.pickImage(
                                source: ImageSource.camera);

                            if (image != null) {
                              imagePath.value = image.path.toString();
                            }
                          },
                          icon: const Icon(
                            Icons.camera_alt,
                            size: 80,
                            color: Colors.orange,
                          )),
                      const Text(
                        "Camera",
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  ),
                  Spacer(),
                  Column(
                    children: [
                      IconButton(
                          onPressed: () async {
                            Get.back();
                            final ImagePicker picker = ImagePicker();
                            final image = await picker.pickImage(
                                source: ImageSource.gallery);

                            if (image != null) {
                              imagePath.value = image.path.toString();
                            }
                          },
                          icon: const Icon(
                            Icons.photo,
                            size: 80,
                            color: Colors.orange,
                          )),
                      const Text(
                        "Gallery",
                        style: TextStyle(fontSize: 16),
                      )
                    ],
                  )
                ],
              ),
            ))));
  }
}
