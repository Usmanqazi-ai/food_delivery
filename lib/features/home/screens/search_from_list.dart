import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:food_delivery/commen/widgets/text_filleds/text_fileds.dart';
import '../../../utils/constants/colors/UColors.dart';

class SearchFromList extends StatefulWidget {
  SearchFromList({super.key});

  @override
  State<SearchFromList> createState() => _SearchFromListState();
}

class _SearchFromListState extends State<SearchFromList> {
  String searchQuery = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UCustomAppBar(
        showBackArrow: true,
        title: Text("Search"),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 6, right: 10, left: 10, bottom: 6),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: UColors.textFilled,
              ),
              child: TextFormField(
                cursorColor: Colors.black,
                onChanged: (value) {
                  setState(() {
                    searchQuery = value.toLowerCase();
                  });
                },
                style: const TextStyle(fontSize: 18),
                decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: Icon(Icons.search),
                    hintStyle: const TextStyle(color: Colors.black45),
                    border: InputBorder.none),
              ),
            ),
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('Categories')
                    .orderBy("itemName")
                    .snapshots(),
                builder:
                    (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text(snapshot.error.toString()));
                  }
                  if (snapshot.connectionState == ConnectionState.active) {
                    List filteredDocs = snapshot.data!.docs.where((doc) {
                      String name = doc['itemName'].toString().toLowerCase();
                      String catName = doc['catName'].toString().toLowerCase();
                      return name.contains(searchQuery) ||
                          catName.contains(searchQuery);
                    }).toList();

                    return ListView.builder(
                      itemBuilder: (_, index) {
                        QueryDocumentSnapshot docCat = filteredDocs[index];
                        return ListTile(
                          title: Text("${docCat["itemName"]}"),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text("${docCat["catName"]}"), Divider()],
                          ),
                        );
                      },
                      physics: ScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: filteredDocs.length,
                      scrollDirection: Axis.vertical,
                    );
                  } else {
                    return Center(
                        child: CircularProgressIndicator(
                      color: UColors.primary,
                    ));
                  }
                },
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
    );
  }
}
