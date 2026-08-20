import 'package:flutter/material.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/features/auth/auth_data/auth_repo.dart';
import 'package:hungry1/features/auth/auth_screens/login_screen.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/root/root.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;
  AuthRepo authRepo = AuthRepo();
 Future<void> _checkLoginStatus() async {
  if (!mounted) return;

  if (authRepo.currentUser != null || authRepo.isGuest) {
    NavigateAndFinish(
      context: context,
      screen: RootScreen(),
    );
  } else {
    NavigateAndFinish(
      context: context,
      screen: LoginScreen(),
    );
  }
}
  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(milliseconds: 200),
      () =>setState(() => _opacity = 1.0) ,
    );
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      _checkLoginStatus();
    });
  }
  // @override
  // void initState() {
  //   Future.delayed(Duration(seconds: 3), () {
  //     if (!mounted) return;
  //     NavigateAndFinish(context: context, screen: LoginScreen());
  //   });
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   appBar: AppBar(),
    //   backgroundColor: AppColors.primary,
    //   body: Column(
    //     children: [
    //       Gap(225),
    //       Center(
    //         child: CustomText(
    //           text: "Hungry?",
    //           size: 40,
    //           weight: FontWeight.bold,
    //         ),
    //       ),
    //       Spacer(),
    //       Image.asset("assets/images/splash/splash.png", fit: BoxFit.contain),
    //     ],
    //   ),
    // );
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 2),
          opacity: _opacity,
          curve: Curves.easeInOut,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Gap(280),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutBack,
                builder: (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: Center(
                  child: CustomText(
                    text: "Hungry?",
                    size: 40,
                    weight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              TweenAnimationBuilder<double>(
                tween: Tween(begin: 40, end: 0),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) =>
                    Transform.translate(offset: Offset(0, value), child: child),
                child: Image.asset('assets/images/splash/splash.png'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
