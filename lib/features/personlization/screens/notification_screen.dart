import 'package:flutter/material.dart';
import 'package:food_delivery/commen/widgets/custom_app_bar/custom_app_bar.dart';

class NotificationScreen extends StatelessWidget {
  final String? type;
  final String? message;
  const NotificationScreen({super.key, this.type, this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UCustomAppBar(
        showBackArrow: true,
        title: Text("Notifications"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              ListTile(
                title: Text(
                  type ?? "no type",
                  style: TextStyle(fontSize: 16),
                ),
                subtitle: Text(
                  message ?? "no message",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              Divider()
            ],
          ),
        ),
      ),
    );
  }
}
