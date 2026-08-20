import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry1/features/auth/auth_screens/profile_screen.dart';
import 'package:hungry1/features/cart/screens/cart_screen.dart';
import 'package:hungry1/features/cubit/states.dart';
import 'package:hungry1/features/home/screen/home_screen.dart';
import 'package:hungry1/features/order_history/screens/order_history_screen.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppIntialState());
  static AppCubit get(context) => BlocProvider.of(context);
  List<Widget> screens = [
    HomeScreen(),
    CartScreen(),
    OrderHistoryScreen(),
    ProfileScreen(),
  ];

  List<BottomNavigationBarItem> bottomItem = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(
      icon: Icon(Icons.shopping_bag_outlined),
      label: "Cart",
    ),
    BottomNavigationBarItem(icon: Icon(Icons.history), label: "Order History"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];
  int currentIndex = 0;
  void changeIndex(int index) {
    currentIndex = index;
    emit(ChangeBottomNavIndex());
  }

  List<String> category = ["All", "Classic", "Slides", "Combo"];
  int categoryIndex = 0;
  void changeCategoryIndex(int index) {
    categoryIndex = index;
    emit(ChangeCategoryIndex());
  }

  List<bool> favorites = List.generate(10, (index) => false);
  void changeFavoriteState(int index) {
    favorites[index] = !favorites[index];
    emit(ChangeFavoriteState());
  }

  double spicyIndex = 5;
  void changeSpicySliderValue(double index) {
    spicyIndex = index;
    emit(ChangeSpicySliderValueState());
  }
  
  List<bool>toppingAdded=List.generate(4, (index)=>false);
  void changeToppingAddedButton(int index) {
    toppingAdded[index] = !toppingAdded[index];
    emit(ChangeToppingAddedButtonState());
  }
  List<int> counter = List.generate(4, (index) => 1);
  void plusCounter(int index){
    counter[index]++;
    emit(CounterPlusState());
  }
  void minusCounter(int index){
    if(counter[index] > 1){
      counter[index]--;
      emit(CounterMinusState());
    }
  }
  void removeCartItem() {
    emit(RemoveCartItemState());
  }
}
