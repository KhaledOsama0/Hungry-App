import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/checkout/widgets/custom_checkout_text.dart';
import 'package:hungry1/features/checkout/widgets/payment_methood.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/widgets/custom_bottom_sheet.dart';

class CheckOutScreen extends StatefulWidget {
  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  String paymentMethod = "cash";
  bool saveCardDetails = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Order Summary",
                size: 20,
                weight: FontWeight.bold,
                color: Colors.black,
                family: "regular_fonts",
              ),
              Gap(5),
              Card(
                elevation: 0,
                color: Colors.white,
                child: ListTile(
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckOutTextScreen(
                        text: "Order",
                        price: "\$16.48",
                        weight: FontWeight.w400,
                        size: 15,
                      ),
                      Gap(10),
                      CheckOutTextScreen(
                        text: "Taxes",
                        price: "\$0.48",
                        weight: FontWeight.w400,
                        size: 15,
                      ),
                      Gap(10),
                      CheckOutTextScreen(
                        text: "Delivery fees",
                        price: "\$2.30",
                        weight: FontWeight.w400,
                        size: 15,
                      ),
                      Gap(5),
                      Divider(),
                      Gap(10),
                      CheckOutTextScreen(
                        text: "Total",
                        price: "\$21.28",
                        weight: FontWeight.bold,
                        size: 18,
                        color: Colors.black,
                      ),
                      Gap(20),
                      CheckOutTextScreen(
                        text: "Estimated delivery time:",
                        price: "15 - 30 mins",
                        weight: FontWeight.w700,
                        size: 11,
                        color: Colors.black,
                      ),
                      Gap(30),
                    ],
                  ),
                ),
              ),
              CustomText(
                text: "Payment methods",
                size: 20,
                weight: FontWeight.bold,
                color: Colors.black,
                family: "regular_fonts",
              ),
              Gap(15),

              GestureDetector(
                onTap: () => setState(() {
                  paymentMethod = "cash";
                }),
                child: PaymentMethod(
                  image: "assets/images/icon/cash.png",
                  text: "Cash on delivery",
                  value: "cash",
                  groupValue: paymentMethod,
                  onChanged: (value) {
                    setState(() {
                      paymentMethod = value!;
                    });
                  },
                ),
              ),
              Gap(15),
              GestureDetector(
                onTap: () => setState(() {
                  paymentMethod = "visa";
                }),
                child: PaymentMethod(
                  contianerColor: Colors.grey.shade200,
                  textColor: Colors.black,
                  image: "assets/images/icon/profileVisa.png",
                  text: "Credit Card\n 3566 **** **** 0505",
                  value: "visa",
                  groupValue: paymentMethod,
                  radioColor: Colors.grey.shade700,
                  fontSize: 12,
                  onChanged: (v) {
                    setState(() {
                      paymentMethod = v!;
                    });
                  },
                ),
              ),
              Gap(15),
              GestureDetector(
                onTap: () => setState(() {
                  saveCardDetails = !saveCardDetails;
                }),
                child: Row(
                  children: [
                    Checkbox(
                      value: saveCardDetails,
                      onChanged: (value) {
                        setState(() {
                          saveCardDetails = value!;
                        });
                      },
                      activeColor: AppColors.primary,
                    ),
                    Gap(5),
                    CustomText(
                      text: "Save card details for future payments",
                      color: Colors.black,
                      size: 12,
                      family: "regular_fonts",
                    ),
                  ],
                ),
              ),
              Gap(300),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 18),
        color: Colors.white,
        height: 70,
        child: Center(
          child: CustomBottomSheet(
            text: "Total",
            price: "\$ 18,43",
            buttonText: "Pay Now",
            onPressed: () {
              showDialog(context: context, builder: (context){
                return AlertDialog(
                  icon: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.check, color: Colors.white,),
                  ),
                  title: CustomText(text: "Payment Successful", color: Colors.black, size: 18, family: "regular_fonts",weight: FontWeight.bold,),
                  content: CustomText(text: "Your order has been placed successfully!", color: Colors.grey.shade700, size: 14, family: "regular_fonts",),
                  actions: [
                    Center(
                      child: CustomButton(onPressed: (){
                        Navigator.pop(context);
                      }, text: "Close", width: 150, height: 40,),
                    )
                  ],
                );
              });
            },
          
            
          ),
        ),
      ),
    );
  }
}
