import 'package:flutter/material.dart';

import '../../../utils/constants/colors/UColors.dart';

class UTextFilled extends StatelessWidget {
  const UTextFilled({
    super.key,
    required this.hint,
    this.startIcon,
    this.isPassword = false,
    this.autoFocus = false,
    this.endIcon,
    this.onTap,
    this.onChanged,
    this.focusNode,
    this.width = double.infinity,
    this.readOnly = false,
    this.keyBoardType = TextInputType.text,
    this.validator,
    this.errorText = "",
    this.initialValue = "",
    this.textEditingController,
    this.prefixText,
  });

  final String hint, errorText;
  final Widget? startIcon, endIcon;
  final bool isPassword, autoFocus, readOnly;
  final VoidCallback? onTap;
  final void onChanged;
  final FocusNode? focusNode;
  final String? initialValue;
  final String? prefixText;
  final double width;
  final TextEditingController? textEditingController;

  final String? Function(String?)? validator;
  final TextInputType keyBoardType;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, right: 10, left: 10, bottom: 6),
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: UColors.textFilled,
      ),
      child: TextFormField(
        readOnly: readOnly,
        onTap: onTap,
        controller: textEditingController,
        validator: validator,
        autofocus: autoFocus,
        focusNode: focusNode,
        keyboardType: keyBoardType,
        textAlign: TextAlign.left,
        cursorColor: Colors.black,
        obscureText: isPassword,
        style: const TextStyle(fontSize: 18),
        decoration: InputDecoration(
            hintText: hint,
            prefixText: prefixText,
            prefixIcon: startIcon,
            suffixIcon: endIcon,
            hintStyle: const TextStyle(color: Colors.black45),
            border: InputBorder.none),
      ),
    );
  }
}
