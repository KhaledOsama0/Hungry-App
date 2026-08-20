import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
    final double? width ;
    final double? height;
    final Color? color;
    final Color? textColor;

  const CustomButton({super.key, required this.text, required this.onPressed, this.width, this.height, this.color, this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width??120,
        height: height??55,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: color ?? AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: CustomText(text: text, color: textColor ?? Colors.white,family: "regular_fonts",)),
      ),
    );
  }
}
