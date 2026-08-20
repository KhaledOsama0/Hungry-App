
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/auth/auth_cubit/bloc_observer.dart';

import 'package:hungry1/features/cubit/cubit.dart';

import 'package:hungry1/splash.dart';

void main() {
  Bloc.observer = MyBlocObserver();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          
          splashColor: Colors.transparent,
          appBarTheme: AppBarTheme(backgroundColor: AppColors.primary),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
