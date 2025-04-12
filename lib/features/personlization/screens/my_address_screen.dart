import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/features/personlization/controllers/my_address_controller.dart';
import 'package:food_delivery/features/personlization/screens/widgets/add_new_address_screen.dart';
import 'package:get/get.dart';

import '../../../Commen/widgets/elevated_button.dart';

class MyAddressScreen extends StatelessWidget {
  MyAddressScreen({super.key});

  MyAddressController controller = Get.put(MyAddressController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const UCustomAppBar(
              showBackArrow: true,
              leadingIcon: "",
              title: Text("My Address"),
            ),
            SizedBox(
              height: 300,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Obx(
                  () => ListView.builder(
                    itemCount: controller.listLength.value,
                    itemBuilder: (BuildContext context, int index) {
                      return Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 20),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: const Color(0xffF6F8FA)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color: Colors.white,
                                    ),
                                    child: Image.asset(
                                      controller.list[index]['icon'],
                                    )),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  flex: 10,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.list[index]["title"],
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                      Text(
                                        controller.list[index]['street'] +
                                            controller.list[index]["address"] +
                                            controller.list[index]
                                                ["postelCode"],
                                        style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xff32343E)),
                                        maxLines: 2,
                                      )
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                GestureDetector(
                                    onTap: () => {
                                          Get.to(AddNewAddressScreen(),
                                              arguments: [
                                                {
                                                  'title': controller
                                                      .list[index]["title"],
                                                  'address': controller
                                                      .list[index]["address"],
                                                  'street': controller
                                                      .list[index]["street"],
                                                  'postelCode': controller
                                                      .list[index]["postelCode"]
                                                },
                                              ]),
                                        },
                                    child: Image.asset(
                                        "assets/icons/edit_icon_orange.png")),
                                const SizedBox(
                                  width: 10,
                                ),
                                GestureDetector(
                                  child: Image.asset(
                                      "assets/icons/delete_icon_orange.png"),
                                  onTap: () async {
                                    Get.dialog(Dialog(
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                                20.0)), //this right here
                                        child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              color: const Color(0xffF0F5FA),
                                            ),
                                            height: 200,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(12.0),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const Text(
                                                    "Do you want to delete this address?",
                                                    style:
                                                        TextStyle(fontSize: 18),
                                                  ),
                                                  const SizedBox(
                                                    height: 30,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      TextButton(
                                                          onPressed: () {
                                                            controller
                                                                .delete(index);
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                          },
                                                          child: const Text(
                                                            "Yes",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .orange,
                                                                fontSize: 20),
                                                          )),
                                                      const Spacer(),
                                                      TextButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                          },
                                                          child: const Text(
                                                            "No",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .orange,
                                                                fontSize: 20),
                                                          ))
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ))));
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          )
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
        child: UElevatedButton(
          btnTitle: 'Add New Address',
          onPressed: () => {Get.to(AddNewAddressScreen())},
        ),
      ),
    );
  }
}
