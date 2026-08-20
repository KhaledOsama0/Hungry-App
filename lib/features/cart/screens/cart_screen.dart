import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:hungry1/features/cart/widgets/cart_item.dart';
import 'package:hungry1/features/checkout/screens/check_out_screen.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/root/root.dart';
import 'package:hungry1/shared/widgets/navigation.dart';


class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {AppCubit.get(context).currentIndex=0;
             NavigateAndFinish(context: context, screen: RootScreen());},
        ),
       
        
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          child: Column(
            children: [
             ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => CartItem(index: index,),
                separatorBuilder: (context, index) => Gap(15),
                itemCount: 4,
              ),
            Gap(40),
              Row(
                
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    
                    children: [
                      CustomText(text: "Total Price",color: Colors.black, size: 18),
                      Gap(5),
                      CustomText(text: "\$ 25.00",color: Colors.black, size: 18),
                    ],
                  ),
                  CustomButton(width: 140, height: 55, text: "CheckOut", onPressed: (){
                    NavigateTo(context: context, screen: CheckOutScreen());
                  })
                ],
              ),
              Gap(40)
            ],
          ),
        ),
        
      ),
      
    );
  }
}
