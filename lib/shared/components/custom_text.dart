import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double size;
  final Color color;
  final FontWeight weight;
  final TextAlign ?align;
  final String ?family;
  final bool isUnderline;
  final int? maxLines;

  const CustomText({super.key, required this.text,  this.size=16,  this.color=Colors.white,  this.weight=FontWeight.normal,  this.align, this.family="Custom_fonts", this.isUnderline=false, this.maxLines,});
  
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign:align ,
      style: TextStyle(  
        
        decoration:isUnderline? TextDecoration.underline:TextDecoration.none,
        decorationColor: Colors.blue,
        decorationThickness: 2.0,
        fontSize: size,
        fontFamily: family,
        color: color,
        fontWeight: weight,
        
      ),
            overflow: TextOverflow.ellipsis,
            maxLines: maxLines,

    );
  }
}
