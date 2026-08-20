import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/features/cubit/states.dart';
import 'package:hungry1/shared/components/custom_text.dart';

class SpicySlider extends StatelessWidget {
  const SpicySlider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        double spicyIndex= AppCubit.get(context).spicyIndex;
        int spicyIndex1=spicyIndex.round();
        return Column
        (
          children: [
            Slider(
              
              min: 1,
              max: 10,
              value: AppCubit.get(context).spicyIndex,
              onChanged: (index) {
                AppCubit.get(context).changeSpicySliderValue(index);
                
              },
              activeColor: AppColors.primary,
            ),
            Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    CustomText(text: "🥶", color: Colors.black),
                    Gap(100),
                    CustomText(text: "🌶️", color: Colors.black),
                  ],
                  
                ),
                
                CustomText(text: spicyIndex1.toString(),color: AppColors.primary,)
              ],
            ),
          ],
        );
      },
    );
  }
}
