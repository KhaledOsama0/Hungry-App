import 'package:flutter/material.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

class ProfileButton extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String text;
  final Widget? screen;
  final Color textColor;
  final String image;
  final Color buttonColor;
  final VoidCallback? onPressed;
  const ProfileButton({super.key, required this.color, required this.borderColor, required this.text,  this.screen, required this.textColor, required this.image, required this.buttonColor, this.onPressed});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 50,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color:borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomButton(
            text: text,
            textColor: textColor,
            onPressed: onPressed ?? () {
              NavigateAndFinish(context: context, screen: screen);
            },
            color:buttonColor,
          ),
          Image.asset(image, width: 30),
        ],
      ),
    );
  }
}
