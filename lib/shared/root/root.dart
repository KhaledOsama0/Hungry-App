import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/features/cubit/states.dart';

class RootScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
              extendBody: true,          // ← ده بيخلي الـ body يمتد تحت الـ bottom nav

            body: AppCubit.get(
              context,
            ).screens[AppCubit.get(context).currentIndex],
            bottomNavigationBar: Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(35),topRight: Radius.circular(35))
              ),
              child: BottomNavigationBar(
                
                backgroundColor: Colors.transparent,
                unselectedItemColor: Colors.grey.shade500,
                selectedItemColor: Colors.white,
                
                elevation: 0.0,
                type: BottomNavigationBarType.fixed,
                items: AppCubit.get(context).bottomItem,
                currentIndex: AppCubit.get(context).currentIndex,
                onTap: AppCubit.get(context).changeIndex,
              ),
            ),
          );
        },
      
    );
  }
}
