import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/features/home/screen/products_detailed/products_detatiled.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

class CardItem extends StatelessWidget {
  final int index;
  const CardItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, right: 8.0),
        child: GestureDetector(
          onTap: () {
            NavigateTo(context: context, screen: ProductDetailedScreen());
          },

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/images/image 6.png", width: 120),
              Gap(10),
              CustomText(
                text: "Cheese burger",
                size: 16,
                weight: FontWeight.bold,
                color: Colors.black,
              ),
              Gap(3),
              CustomText(text: "Wendy's Burger", color: Colors.grey, size: 14),
              Row(
                children: [
                  CustomText(text: "⭐ 4.9", color: Colors.black),
                  Spacer(),
                  IconButton(
                    onPressed: () {
                      AppCubit.get(context).changeFavoriteState(index);
                    },
                    icon: Icon(
                      AppCubit.get(context).favorites[index]
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: AppColors.primary,
                    ),
                    color: AppColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
