import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/checkout/screens/check_out_screen.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/widgets/navigation.dart';
class OrderHistoryCard extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return  Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 8.0,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/images/image 6.png", width: 100),
                        Column(
                          children: [
                            CustomText(
                              text: "Chease Burger",
                              color: Colors.black,
                              size: 18,
                              family: "regular_fonts",
                              weight: FontWeight.bold,
                            ),
                            Gap(5),
                            CustomText(
                              text: "Quantity: 1",
                              color: Colors.grey.shade600,
                              size: 14,
                              family: "regular_fonts",
                            ),
                            Gap(5),
                            CustomText(
                              text: "May 20, 2023",
                              color: Colors.grey.shade600,
                              size: 14,
                              family: "regular_fonts",
                            ),
                            Gap(5),
                            CustomText(
                              text: "20\$",
                              color: Colors.black,
                              size: 16,
                              family: "bold_fonts",
                            ),
                            
                          ],
                        ),
                      ],
                    ),
                    Gap(20),
                    CustomButton(
                      width: double.infinity,
                          text: "Order Again",
                          onPressed: () {
                            NavigateTo(context: context, screen: CheckOutScreen());
                          },
                        ),
                  ],
                ),
              ),
            );
  }
}