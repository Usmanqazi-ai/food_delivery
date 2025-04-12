import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UCustomAppBar(
        showBackArrow: true,
        leadingIcon: "",
        actions: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: const Color(0xFFECF0F4)),
            child: IconButton(
                onPressed: () {},
                icon: Image.asset(
                  "assets/icons/more_icon.png",
                )),
          ),
        ],
        title: const Text("My Order"),
      ),
      body: Column(mainAxisSize: MainAxisSize.min, children: [
        TabBar(
            controller: tabController,
            labelColor: Colors.orange,
            unselectedLabelColor: Colors.black,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(width: 3.0, color: Colors.orange),
                insets: EdgeInsets.symmetric(horizontal: 24.0)),
            tabs: const [
              Tab(
                child: Text(
                  "Ongoing",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
              Tab(
                child: Text(
                  "History",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
              ),
            ]),
        Expanded(
          child: TabBarView(controller: tabController, children: [
            ListView.builder(
              itemBuilder: (
                _,
                index,
              ) {
                return Padding(
                  padding:
                      const EdgeInsets.only(right: 24.0, left: 24, bottom: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Food",
                        style: TextStyle(
                          fontSize: 14,
                        ),
                      ),
                      const Divider(),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color(0xff98A8B8),
                            ),
                            child: const Image(
                              alignment: Alignment.center,
                              image: AssetImage("assets/images/apple_icon.png"),
                              height: 57,
                              width: 61,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Text(
                                    "Pizza hut",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(
                                    width: 120,
                                  ),
                                  Text(
                                    "#162432",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xff6B6E82)),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [
                                  const Text(
                                    "\$35.25",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Container(
                                    color: const Color(0xffCACCDA),
                                    width: 1,
                                    height: 16,
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const Text(
                                    "03 Items",
                                    style: TextStyle(
                                        fontSize: 12, color: Color(0xff6B6E82)),
                                  )
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 140,
                            height: 38,
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    )),
                                onPressed: () {},
                                child: const Text(
                                  "Track Order",
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                )),
                          ),
                          Spacer(),
                          SizedBox(
                            height: 38,
                            width: 140,
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: Colors.orange,
                                    style: BorderStyle.solid,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  )),
                              child: Text(
                                "Cancel",
                                style: TextStyle(color: Colors.orange),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                );
              },
              itemCount: 4,
              scrollDirection: Axis.vertical,
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemBuilder: (
                  _,
                  index,
                ) {
                  return Padding(
                    padding: const EdgeInsets.only(
                        right: 24.0, left: 24, bottom: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Food",
                          style: TextStyle(
                            fontSize: 14,
                          ),
                        ),
                        const Divider(),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(1),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Color(0xff98A8B8),
                              ),
                              child: const Image(
                                alignment: Alignment.center,
                                image:
                                    AssetImage("assets/images/apple_icon.png"),
                                height: 57,
                                width: 61,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Text(
                                      "Pizza hut",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      width: 120,
                                    ),
                                    Text(
                                      "#162432",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xff6B6E82)),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    const Text(
                                      "\$35.25",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Container(
                                      color: const Color(0xffCACCDA),
                                      width: 1,
                                      height: 16,
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const Text(
                                      "29 Jan, 12:30",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xff6B6E82)),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                            color: const Color(0xff6B6E82),
                                            borderRadius:
                                                BorderRadius.circular(100)),
                                      ),
                                    ),
                                    const Text(
                                      "03 Items",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xff6B6E82)),
                                    )
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              height: 38,
                              width: 140,
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                      color: Colors.orange,
                                      style: BorderStyle.solid,
                                      width: 1,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    )),
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(color: Colors.orange),
                                ),
                              ),
                            ),
                            Spacer(),
                            SizedBox(
                              width: 140,
                              height: 38,
                              child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.orange,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      )),
                                  onPressed: () {},
                                  child: const Text(
                                    "Track Order",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  )),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                itemCount: 4,
                scrollDirection: Axis.vertical,
              ),
            ),
          ]),
        )
      ]),
    );
  }
}
