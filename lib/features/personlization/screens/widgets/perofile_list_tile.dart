import 'package:flutter/material.dart';

class ProfileListTile extends StatelessWidget {
  const ProfileListTile({
    super.key,
    this.leadingIcon,
    this.trailingIcon = "assets/icons/forword_icon.png",
    required this.title,
    this.onTap,
  });

  final String? leadingIcon;
  final String? trailingIcon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: Colors.white,
          ),
          child: Image.asset(
            leadingIcon!,
          )),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16),
      ),
      trailing: Image.asset(trailingIcon!),
      onTap: onTap,
    );
  }
}
