import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class CustomBottomSheet extends StatelessWidget {
  final String text;
  final String price;
  final Color? color;
  final String buttonText;
  final VoidCallback onPressed;
  const CustomBottomSheet({
    super.key,
    required this.text,
    required this.price,
    this.color,
    required this.buttonText,
    required this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          children: [
            CustomText(text: text, color: Colors.black, size: 18),
            Gap(5),
            CustomText(text: price, color: Colors.black, size: 18),
          ],
        ),
        CustomButton(
          text: buttonText,
          width: 140,
          
          onPressed: onPressed,
        ),
      ],
    );
  }
}
