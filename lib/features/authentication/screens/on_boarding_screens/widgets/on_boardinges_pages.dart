import 'package:flutter/material.dart';

class OnBoardingPages extends StatelessWidget {
  const OnBoardingPages(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.img});

  final String title, subtitle, img;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            image: AssetImage(
              img,
            ),
            height: 292,
            width: 240,
          ),
          const SizedBox(
            height: 50,
          ),
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 16,
                color: Color.fromRGBO(100, 105, 130, 1)),
          ),
        ],
      ),
    );
  }
}
