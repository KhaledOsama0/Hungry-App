import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final bool? isPassword;
  final bool ?isConfirmPasswoed;
  final String text;
  final IconData prefix;
  final IconData? suffix;
  final TextEditingController controller;
  final VoidCallback? onpressed;
  final TextInputType type;
  final double? radius;
  final String? Function(String?)? validator;
  const CustomTextFormField({
    super.key,
    this.onpressed,
    this.isPassword,
    required this.text,
    required this.prefix,
    this.suffix,
    required this.controller,
    required this.type,
    this.validator, this.isConfirmPasswoed, this.radius,

  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(
        focusColor: Colors.white,
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(radius ?? 7)),
        errorStyle: TextStyle(color: Colors.orange),
        hintText: text,
        
        prefixIcon: Icon(prefix),
        suffixIcon: IconButton(onPressed: onpressed, icon: Icon(suffix)),
      ),
      obscureText: isPassword ?? false,
      validator: validator,
    );
  }
}
