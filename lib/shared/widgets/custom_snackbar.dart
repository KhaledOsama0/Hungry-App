import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/shared/components/custom_text.dart';

SnackBar CustomSncakBar(errorMessage,){
  return  SnackBar(
          showCloseIcon: true,
          
          padding: EdgeInsets.all(10),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 5),
          backgroundColor: Color.fromARGB(255, 118, 12, 4),
          content: Row(
            children: [
              Icon(Icons.info_outline,color: Colors.white,),
              Gap(10),
              Expanded(
                child: CustomText(
                  maxLines: 2,
                  size: 12,
                  text: errorMessage,
                  family: "regular_fonts",
                  color: Colors.white,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
}