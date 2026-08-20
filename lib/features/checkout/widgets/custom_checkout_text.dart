import 'package:flutter/material.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class CheckOutTextScreen extends StatelessWidget {
  final String text;
  final String price;
  final FontWeight weight;
  final double size;
  final Color?color;

  const CheckOutTextScreen({super.key, required this.text, required this.price, required this.weight, required this.size, this.color});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: text,
          color: color ?? Colors.grey.shade600,
          size: size,
          weight: weight,
          family: "regular_fonts",
        ),
        CustomText(
          text: price,
          color: color ?? Colors.grey.shade600,
          size: size,
          weight: weight,
          family: "regular_fonts",
        ),
      ],
    );
  }
}
