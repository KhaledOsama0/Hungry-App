import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/cart/screens/cart_screen.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/features/cubit/states.dart';
import 'package:hungry1/features/home/screen/products_detailed/widgets/spicy_slider.dart';
import 'package:hungry1/features/home/screen/products_detailed/widgets/topping_item.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

class ProductDetailedScreen extends StatelessWidget {
  const ProductDetailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> topping = ["Tomato", "Onions", "Pickles", "Bacons"];
    List<String> toppingImages = [
      "assets/images/test/tomato.png",
      "assets/images/test/onions.png",
      "assets/images/test/pickles.png",
      "assets/images/test/Bacons.png",
    ];

    List<String> sideTopping = ["Potatos", "Coleslaw", "Onion Rings", "Salad"];
    List<String> sideToppingImages = [
      "assets/images/test/potatos.png",
      "assets/images/test/Coleslaw.png",
      "assets/images/test/onion.png",
      "assets/images/test/Salad.png",
    ];
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/detail/sandwitch_detail.png",
                        width: 120,
                      ),
                      Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text:
                                "Customize Your Burger\n to Your Tastes.\n Ultimate Experience",
                            color: Colors.black,
                            size: 14,
                            weight: FontWeight.w200,
                          ),
                          SpicySlider(),
                        ],
                      ),
                    ],
                  ),
                  Gap(30),
                  CustomText(
                    text: "Topings",
                    size: 20,
                    color: Colors.black,
                    weight: FontWeight.bold,
                  ),
                  Gap(50),
                  SizedBox(
                    height: 140,

                    child: ListView.separated(
                      clipBehavior: Clip.none,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => ToppingItem(
                        index: index,
                        image: toppingImages[index],
                        type: topping[index],
                      ),
                      separatorBuilder: (context, index) => Gap(20),
                      itemCount: 4,
                    ),
                  ),
                  Gap(10),
                  CustomText(
                    text: "Side options",
                    size: 20,
                    color: Colors.black,
                    weight: FontWeight.bold,
                  ),
                  Gap(30),
                  SizedBox(
                    height: 140,

                    child: ListView.separated(
                      clipBehavior: Clip.none,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => ToppingItem(
                        index: index,
                        image: sideToppingImages[index],
                        type: sideTopping[index],
                      ),
                      separatorBuilder: (context, index) => Gap(20),
                      itemCount: 4,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          CustomText(
                            text: "Total",
                            color: Colors.black,
                            size: 22,
                          ),
                          Gap(5.0),
                          CustomText(
                            text: "\$ 18",
                            size: 25,
                            weight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ],
                      ),
                      CustomButton(
                        width: 160,
                        height: 55,
                        text: "Add to Cart",
                        onPressed: () {
                          NavigateTo(
                            context: context,
                            screen: CartScreen(),
                          );
                        },
                      ),
                    ],
                  ),
                  Gap(20),
                ],
                
              ),
            ),
          ),
        );
      },
    );
  }
}
