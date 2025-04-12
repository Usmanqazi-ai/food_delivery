import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UCustomAppBar(
      {super.key,
      this.title,
      required this.showBackArrow,
      this.leadingIcon,
      this.bottom,
      this.actions,
      this.leadingIconBgColor = const Color(0xFFECF0F4),
      this.backGroundColor = Colors.white,
      this.leadingIconOnPressed,
      this.backIcon = 'assets/images/back_arrow.png'});

  final Widget? title;
  final PreferredSizeWidget? bottom;
  final bool showBackArrow;
  final String? leadingIcon;
  final String backIcon;
  final List<Widget>? actions;
  final VoidCallback? leadingIconOnPressed;
  final Color backGroundColor;
  final Color leadingIconBgColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 10, bottom: 10),
      child: AppBar(
        bottom: bottom,
        scrolledUnderElevation: 0,
        backgroundColor: backGroundColor,
        automaticallyImplyLeading: false,
        leading: showBackArrow
            ? Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: leadingIconBgColor),
                child: IconButton(
                    onPressed: () => Get.back(), icon: Image.asset(backIcon)),
              )
            : leadingIcon != null
                ? Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: const Color(0xFFECF0F4)),
                    child: IconButton(
                      onPressed: leadingIconOnPressed,
                      icon:
                          Image.asset(width: 20, height: 20, leadingIcon ?? ""),
                    ))
                : null,
        title: title,
        actions: actions,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(75);
}
