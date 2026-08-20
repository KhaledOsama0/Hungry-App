import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class PaymentMethod extends StatefulWidget {
  final String image;
  final String text;
  final String value;
  final String groupValue;
  final Color? contianerColor;
  final Color? textColor;
  final Color? radioColor;
  final String? subText;
  final double? fontSize;
  final Function onChanged;

  const PaymentMethod({
    super.key,
    required this.image,
    required this.text,
    required this.value,
    required this.groupValue,
    this.contianerColor,
    this.textColor,
    this.fontSize,
    required this.onChanged,
    this.radioColor,
    this.subText,
  });

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      leading: Image.asset(widget.image,width: 40, height: 40),
      title: CustomText(
        text: widget.text,
        size: 12,
        color: AppColors.primary,
        family: "regular_fonts",
      ),
      subtitle: CustomText(
        text: widget.subText ?? "3566 **** **** 0505",
        color: AppColors.primary,
        family: "regular_fonts",
      ),
      trailing: RadioGroup(
        groupValue: widget.groupValue,
        onChanged: (v) {
          widget.onChanged(v);
        },
        child: Radio(
          value: widget.value,
          activeColor: widget.radioColor ?? Colors.grey,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 17, vertical: 0),
    );
  }
}
// Column(
//       children: [
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 15),
//           height: 60,
//           width: double.infinity,
//           decoration: BoxDecoration(
//             color: widget.contianerColor ?? Color(0xff3C2F2F),
//             borderRadius: BorderRadius.circular(15),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.5),
//                 spreadRadius: 2,
//                 blurRadius: 5,
//                 offset: Offset(0, 3), // changes position of shadow
//               ),
//             ],
//           ),
//           child: Center(
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Image.asset(widget.image, width: 40, height: 40),
//                 Gap(15),
//                 CustomText(
//                   text: widget.text,
//                   size: 14,
//                   weight: FontWeight.w500,
//                   color: widget.textColor ?? Colors.white,
//                   family: "regular_fonts",
//                 ),
//                 Spacer(),

//                 RadioGroup(
//                   groupValue: widget.groupValue,
//                   onChanged: (v) {
//                     widget.onChanged(v);
//                   },
//                   child: Radio(
//                     value: widget.value,
//                     activeColor: widget.radioColor ?? Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
