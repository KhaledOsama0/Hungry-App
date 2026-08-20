import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/auth/auth_cubit/cubit.dart';
import 'package:hungry1/features/auth/auth_cubit/states.dart';
import 'package:hungry1/features/auth/auth_data/auth_repo.dart';
import 'package:hungry1/features/auth/auth_screens/sign_up.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/components/custom_text_form_field.dart';
import 'package:hungry1/shared/root/root.dart';
import 'package:hungry1/shared/widgets/custom_snackbar.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

// ignore: must_be_immutable
class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

GlobalKey<FormState> _formkey = GlobalKey<FormState>();
TextEditingController _emailController = TextEditingController();

TextEditingController _passController = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  bool isConfirmPassword = true;
  IconData confirmPassSuffix = Icons.visibility_outlined;

  AuthRepo authRepo = AuthRepo();

  void initState() {
    _emailController.text = "khaled@gmail.com";
    _passController.text = "123456789";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthCubit (),
      child: BlocConsumer<AuthCubit, AuthStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            NavigateAndFinish(context: context, screen: RootScreen());
          } else if (state is LoginErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(CustomSncakBar(state.er));
          }
        },
        builder: (context, state) => GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            backgroundColor: AppColors.primary,
            appBar: AppBar(),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      Gap(120),
                      CustomText(
                        text: "Hungry?",
                        size: 40,
                        weight: FontWeight.bold,
                      ),
                      Gap(10),
                      CustomText(
                        text: "Welcome back, Discover our hot offers",
                        size: 14,
                        family: "regular_fonts",
                        weight: FontWeight.w700,
                      ),
                      Gap(40),
                      CustomTextFormField(
                        type: TextInputType.emailAddress,
                        text: "Email Address",
                        prefix: Icons.email_outlined,
                        controller: _emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your Email Address";
                          }
                          return null;
                        },
                      ),
                      Gap(15),
                      CustomTextFormField(
                        type: TextInputType.visiblePassword,
                        isPassword: AuthCubit.get(context).isPassword,
                        text: "Password",
                        prefix: Icons.lock,
                        controller: _passController,
                        suffix: AuthCubit.get(context).passSuffix,
                        onpressed: () {
                          AuthCubit.get(context).changePassIcon();
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your password";
                          }
                          return null;
                        },
                      ),
                      Gap(40),
                      Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: state is LoginLoadingState
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                              )
                            : TextButton(
                                onPressed: () {
                                  if (_formkey.currentState!.validate()) {
                                    AuthCubit.get(context).login(
                                      _emailController.text.trim(),
                                      _passController.text.trim(),
                                    );
                                  }
                                },
                                child: Center(
                                  child: CustomText(
                                    text: "Login",
                                    size: 25,
                                    color: AppColors.primary,
                                    align: TextAlign.center,
                                  ),
                                ),
                              ),
                      ),
                      Gap(20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CustomText(
                            size: 14,
                            text: "Don’t have account ?",
                            family: "regular_fonts",
                            weight: FontWeight.bold,
                          ),
                          TextButton(
                            onPressed: () {
                              NavigateAndFinish(
                                context: context,
                                screen: SignUp(),
                              );
                            },
                            child: CustomText(
                              text: "Register Now",
                              family: "regular_fonts",
                              weight: FontWeight.bold,
                              isUnderline: false,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      Gap(20),
                      GestureDetector(
                        onTap: () {
                          NavigateAndFinish(
                            context: context,
                            screen: RootScreen(),
                          );
                        },
                        child: Center(
                          child: CustomText(
                            text: "Continue as a guist ?",
                            size: 18,
                            weight: FontWeight.bold,
                            family: "regular_fonts",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
