import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MapBottomSheet extends StatefulWidget {
  const MapBottomSheet({
    super.key,
  });

  @override
  State<MapBottomSheet> createState() => _MapBottomSheetState();
}

class _MapBottomSheetState extends State<MapBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.18, // Initial size of the bottom sheet
      minChildSize: 0.18, // Minimum size
      maxChildSize: 0.65, // Maximum size
      expand: true,
      builder: (context, scrollController) {
        return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(top: 24.0, left: 24, right: 24),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                  "assets/icons/restuarant_image.png"),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Uttora Coffee House",
                                    style: TextStyle(fontSize: 16),
                                  ),
                                  Text(
                                    "Orderd at 06 Sept, 10:00pm",
                                    style: TextStyle(
                                        fontSize: 14, color: Color(0xffA0A5BA)),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "2x Burger",
                                    style: TextStyle(
                                        fontSize: 13, color: Color(0xff646982)),
                                  ),
                                  Text(
                                    "4x Sandwitch",
                                    style: TextStyle(
                                        fontSize: 13, color: Color(0xff646982)),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 40,
                        ),
                        const Text(
                          "20 min",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "Estimated delivery time",
                          style:
                              TextStyle(fontSize: 14, color: Color(0xffA0A5BA)),
                        ),
                        SizedBox(
                          height: 25,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Colors.orange,
                                  ),
                                  padding: const EdgeInsets.all(7),
                                  child: Image.asset(
                                      height: 7,
                                      width: 7,
                                      "assets/icons/check_icon.png"),
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: const Color(0xffBFBCBA),
                                )
                              ],
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            const Text(
                              "Your order has been received",
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xffA0A5BA)),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Colors.orange,
                                  ),
                                  padding: const EdgeInsets.all(7),
                                  child: Image.asset(
                                      height: 7,
                                      width: 7,
                                      "assets/icons/check_icon.png"),
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: const Color(0xffBFBCBA),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            const Text(
                              "The restaurant is preparing your food",
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xffA0A5BA)),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Colors.orange,
                                  ),
                                  padding: const EdgeInsets.all(7),
                                  child: Image.asset(
                                      height: 7,
                                      width: 7,
                                      "assets/icons/check_icon.png"),
                                ),
                                Container(
                                  width: 1,
                                  height: 30,
                                  color: const Color(0xffBFBCBA),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            const Text(
                              "Your order has been picked up for delivery",
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xffA0A5BA)),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Colors.orange,
                              ),
                              padding: const EdgeInsets.all(7),
                              child: Image.asset(
                                  height: 7,
                                  width: 7,
                                  "assets/icons/check_icon.png"),
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            const Text(
                              "Order arriving soon!",
                              style: TextStyle(
                                  fontSize: 13, color: Color(0xffA0A5BA)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Container(
                      padding: EdgeInsets.all(24),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          border:
                              Border.all(width: 1, color: Color(0xffE8E8E8)),
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(20),
                              topLeft: Radius.circular(20))),
                      child: Row(
                        children: [
                          CircleAvatar(
                            child:
                                Image.asset("assets/images/profile_image.png"),
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Robert F.",
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "Courier",
                                style: TextStyle(
                                    fontSize: 14, color: Color(0xffA0A5BA)),
                              ),
                            ],
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: () async {
                              final Uri url =
                                  Uri(scheme: "tel", path: "03004444444");
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url);
                              } else {
                                print("Not Launch");
                              }
                              setState(() {});
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(15),
                            ),
                            child:
                                Image.asset("assets/icons/phone_call_icon.png"),
                          ),
                          OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                shape: const CircleBorder(
                                    side: BorderSide(color: Colors.orange)),
                                padding: const EdgeInsets.all(15),
                              ),
                              onPressed: () async {
                                final Uri url =
                                    Uri(scheme: "sms", path: "03094444444");
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                } else {
                                  print("Not Launch");
                                }
                                setState(() {});
                              },
                              child: Image.asset("assets/icons/msg_icon.png"))
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ));
      },
    );
  }
}
