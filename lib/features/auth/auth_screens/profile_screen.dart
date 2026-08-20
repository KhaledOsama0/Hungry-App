import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hungry1/core/constants/app_color.dart';
import 'package:hungry1/features/auth/auth_cubit/cubit.dart';
import 'package:hungry1/features/auth/auth_cubit/states.dart';
import 'package:hungry1/features/auth/auth_data/user_model.dart';
import 'package:hungry1/features/auth/auth_widgets/profile_button.dart';
import 'package:hungry1/features/checkout/widgets/payment_methood.dart';
import 'package:hungry1/features/cubit/cubit.dart';
import 'package:hungry1/shared/components/custom_button.dart';
import 'package:hungry1/shared/components/custom_text_form_field.dart';
import 'package:hungry1/shared/root/root.dart';
import 'package:hungry1/shared/widgets/custom_snackbar.dart';
import 'package:hungry1/shared/widgets/navigation.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String paymentMethod = "cash";

  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController addressController = TextEditingController();
  TextEditingController visaController = TextEditingController();

  TextEditingController phoneController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthCubit()..loadUserData(),
      child: BlocConsumer<AuthCubit, AuthStates>(
        listener: (context, state) {
          if (state is ProfileSuccessState) {
            final cubit = AuthCubit.get(context);

            nameController.text = cubit.userModel?.name ?? "";

            emailController.text = cubit.userModel?.email ?? "";

            addressController.text = cubit.userModel?.address ?? "";

            visaController.text = cubit.userModel?.visa ?? "22222 2 22222 2";
          }
          if (state is UpdateProfileSuccessState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(CustomSncakBar("Profile Updated Successfuly"));
          }
        },
        builder: (context, state) {
          UserModel? userModel = AuthCubit.get(context).userModel;
          final cubit = AuthCubit.get(context);

          return RefreshIndicator(
            color: AppColors.primary,
            backgroundColor: Colors.white,
            displacement: 50,
            onRefresh: () async {
              await AuthCubit.get(context).loadUserData();
            },
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Scaffold(
                appBar: AppBar(toolbarHeight: 0.0, elevation: 0.0),

                backgroundColor: AppColors.primary,
                body: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Skeletonizer(
                    enabled: state is ProfileLoadingState,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Form(
                        key: formKey,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {
                                    NavigateAndFinish(
                                      context: context,
                                      screen: RootScreen(),
                                    );
                                    AppCubit.get(context).currentIndex -= 1;
                                  },
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.settings,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: ClipOval(
                                child: cubit.profileImagePath != null
                                    ? Image.file(
                                        File(cubit.profileImagePath!),
                                        fit: BoxFit.cover,
                                      )
                                    : Image.network(
                                        userModel?.image ?? "",
                                        fit: BoxFit.cover,
                                        key: ValueKey(userModel?.image),
                                        errorBuilder: (_, __, ___) =>
                                            const Icon(Icons.person),
                                      ),
                              ),
                            ),
                            Gap(15),
                            CustomButton(
                              text: "Upload Image",
                              onPressed: () {
                                AuthCubit.get(context).UploadProfileImage();
                              },
                              color: Colors.white,
                              textColor: AppColors.primary,
                              width: 170,
                              height: 50,
                            ),
                            Gap(30),
                            CustomTextFormField(
                              text: nameController.text,
                              prefix: Icons.person,
                              controller: nameController,
                              type: TextInputType.text,
                              radius: 15,
                            ),
                            Gap(15),
                            CustomTextFormField(
                              text: emailController.text,
                              prefix: Icons.email,
                              controller: emailController,
                              type: TextInputType.emailAddress,
                              radius: 15,
                            ),

                            Gap(15),
                            CustomTextFormField(
                              text: userModel?.address ?? "El Mansoura",
                              prefix: Icons.location_on,
                              controller: addressController,
                              type: TextInputType.text,
                              radius: 15,
                            ),
                            Gap(15),
                            Divider(color: Colors.white, thickness: 1),
                            Gap(25),

                            AuthCubit.get(context).userModel?.visa != null
                                ? GestureDetector(
                                    onTap: () => setState(() {
                                      paymentMethod = "visa";
                                    }),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: PaymentMethod(
                                        contianerColor: Colors.grey.shade200,
                                        textColor: Colors.black,
                                        image:
                                            "assets/images/icon/profileVisa.png",
                                        text: "Creadit Card",
                                        value: "visa",
                                        subText: "3333 **** **** 2222",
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
                                  )
                                : CustomTextFormField(
                                    text: userModel?.visa ?? "22222 2 22222 2",
                                    prefix: Icons.credit_card,
                                    controller: visaController,
                                    type: TextInputType.text,
                                    radius: 15,
                                  ),
                            Gap(30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                state is UpdateProfileLoadingState
                                    ? Container(
                                        width: 170,
                                        height: 55,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 20,
                                          vertical: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      )
                                    : ProfileButton(
                                        color: Colors.white,
                                        borderColor: AppColors.primary,
                                        text: "Update",
                                        textColor: AppColors.primary,
                                        image: "assets/images/edit.png",
                                        buttonColor: Colors.white,
                                        onPressed: () {
                                          if (formKey.currentState!
                                              .validate()) {
                                            AuthCubit.get(
                                              context,
                                            ).updateUserData(
                                              nameController.text,
                                              emailController.text,
                                              addressController.text,
                                              visaController.text,
                                              AuthCubit.get(
                                                context,
                                              ).profileImagePath,
                                            );
                                          }
                                        },
                                      ),
                                state is LogOutLoadingState
                                    ? Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      )
                                    : ProfileButton(
                                        color: AppColors.primary,
                                        borderColor: Colors.white,
                                        text: "Log Out",
                                        textColor: Colors.white,
                                        image: "assets/images/sign-out.png",
                                        buttonColor: AppColors.primary,
                                        onPressed: () => cubit.Logout(context),
                                      ),
                              ],
                            ),
                            Gap(200),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
