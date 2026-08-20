import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/shared/components/custom_text.dart';
class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      AppCubit.get(context).category.length,
                      (index) {
                        return GestureDetector(
                          onTap: () =>
                              AppCubit.get(context).changeCategoryIndex(index),
                          child: Container(
                            margin: EdgeInsets.only(right: 10),
                            padding: EdgeInsets.symmetric(
                              horizontal: 27,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:
                                  AppCubit.get(context).categoryIndex == index
                                  ? AppColors.primary
                                  : Colors.grey.shade200,
                            ),
                            child: CustomText(
                              text: AppCubit.get(context).category[index],
                              color:
                                  AppCubit.get(context).categoryIndex == index
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
  }
}