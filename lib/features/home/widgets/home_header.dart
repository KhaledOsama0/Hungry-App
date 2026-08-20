import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class HomeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: "Hungry?",
              size: 40,
              weight: FontWeight.bold,
              color: AppColors.primary,
            ),
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage("assets/images/Mask group.png"),
            ),
          ],
        ),
        Gap(5.0),
        CustomText(
          text: "Hello, Khaled Osama",
          color: Colors.black,
          family: "regular_fonts",
        ),
      ],
    );
  }
}
