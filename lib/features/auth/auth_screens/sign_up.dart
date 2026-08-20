import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/auth/auth_cubit/cubit.dart';
import 'package:hungry1/features/auth/auth_cubit/states.dart';
import 'package:hungry1/features/auth/auth_screens/login_screen.dart';
import 'package:hungry1/shared/components/custom_text.dart';
import 'package:hungry1/shared/components/custom_text_form_field.dart';
import 'package:hungry1/shared/root/root.dart';
import 'package:hungry1/shared/widgets/custom_snackbar.dart';
import 'package:hungry1/shared/widgets/navigation.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },

      child: BlocProvider(
        create: (context) => AuthCubit(),
        child: BlocConsumer<AuthCubit, AuthStates>(
          listener: (context, state) {
            if (state is RegisterSuccessState) {
              NavigateAndFinish(context: context, screen: RootScreen());
            } else if (state is RegisterErrorState) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(CustomSncakBar(state.er));
            }
          },
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(),
              backgroundColor: AppColors.primary,
              body: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Form(
                    key: _formkey,
                    child: Column(
                      children: [
                        Gap(85),
                        CustomText(
                          text: "Hungry?",
                          size: 25,
                          weight: FontWeight.bold,
                        ),
                        Gap(10),
                        CustomText(
                          text: "Discover delicious meals made just for you",
                          size: 12,
                          family: "regular_fonts",
                          weight: FontWeight.w700,
                        ),
                        Gap(30),
                        CustomTextFormField(
                          text: "Name",
                          prefix: Icons.person,
                          controller: _nameController,
                          type: TextInputType.name,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your name";
                            }
                            return null;
                          },
                        ),
                        Gap(15),
                        CustomTextFormField(
                          text: "Email Address",
                          prefix: Icons.email_outlined,
                          controller: _emailController,
                          type: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your email";
                            }
                            return null;
                          },
                        ),
                        Gap(15),
                        CustomTextFormField(
                          text: "Password",
                          prefix: Icons.lock_outline,
                          controller: _passController,
                          type: TextInputType.visiblePassword,
                          isPassword: AuthCubit.get(context).isPassword,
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

                        Gap(30),
                        Container(
                          width: double.infinity,
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: state is RegisterLoadingState
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: AppColors.primary,
                                  ),
                                )
                              : TextButton(
                                  onPressed: () {
                                    AuthCubit.get(context).signUp(
                                      _nameController.text.trim(),
                                      _emailController.text.trim(),
                                      _passController.text.trim(),
                                    );
                                  },
                                  child: CustomText(
                                    text: "Sign Up",
                                    size: 25,
                                    weight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                        ),
                        Gap(20),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(
                              text: "Already have account?",
                              family: "regular_fonts",
                              size: 14,
                              weight: FontWeight.bold,
                            ),
                            TextButton(
                              onPressed: () {
                                NavigateAndFinish(
                                  context: context,
                                  screen: LoginScreen(),
                                );
                              },
                              child: CustomText(
                                text: "Login Now",
                                color: Colors.blue,
                                family: "regular_fonts",
                                size: 16,
                                weight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
