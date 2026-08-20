import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry1/core/network/api_error.dart';
import 'package:hungry1/features/auth/auth_cubit/states.dart';
import 'package:hungry1/features/auth/auth_data/auth_repo.dart';
import 'package:hungry1/features/auth/auth_data/user_model.dart';
import 'package:hungry1/features/auth/auth_screens/login_screen.dart';
import 'package:hungry1/shared/widgets/navigation.dart';
import 'package:image_picker/image_picker.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(InitialLoginState());
  static AuthCubit get(context) => BlocProvider.of(context);
  bool isPassword = true;
  IconData passSuffix = Icons.visibility_outlined;

  void changePassIcon() {
    isPassword = !isPassword;
    passSuffix = isPassword
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;
    emit(ChangePassIcon());
  }

  AuthRepo authRepo = AuthRepo();

  Future<void> login(String email, String password) async {
    try {
      emit(LoginLoadingState());
      final user = await authRepo.login(email, password);

      if (user != null) {
        emit(LoginSuccessState());
      } else {
        emit(LoginErrorState("Failed to login"));
      }
    } catch (e) {
      if (e is ApiError) {
        print (e.toString());
        emit(LoginErrorState(e.message));
      } else {
        emit(LoginErrorState("Something went wrong"));
      }
    }
  }

  Future<void> signUp(String name, String email, String password) async {
    try {
      emit(RegisterLoadingState());
      final user = await authRepo.signUp(name, email, password);
      if (user != null) {
        emit(RegisterSuccessState());
        // NavigateAndFinish(context: context, screen: RootScreen());
      } else {
        emit(RegisterErrorState("Failed to create account"));
      }
    } catch (e) {
      if (e is ApiError) {
        emit(RegisterErrorState(e.message));
      } else {
        emit(RegisterErrorState("Something went wrong"));
      }
    }
  }

  UserModel? userModel;
  Future<void> loadUserData() async {
    try {
      emit(ProfileLoadingState());

      final user = await authRepo.getProfileData();

      if (user != null) {
        userModel = user;
        emit(ProfileSuccessState());
      } else {
        emit(ProfileErrorState("Failed to load user data"));
      }
    } catch (e) {
      emit(ProfileErrorState(e.toString()));
    }
  }

  Future<void> updateUserData(
    String name,
    String email,
    String address,
    String visa,
    String? image,
  ) async {
    try {
      emit(UpdateProfileLoadingState());
      final user = await authRepo.updateProfileDatat(
        name: name,
        email: email,
        visa: visa,
        image: image,
        address: address,
      );
      if (user != null) {
        userModel = user;
        emit(UpdateProfileSuccessState());
        await loadUserData();
      }
    } catch (e) {
      print("ERROR: $e");
      emit(UpdateProfileErrorState(e.toString()));
    }
  }

  String? profileImagePath;
  Future<void> UploadProfileImage() async {
    final pickedImage = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      profileImagePath = pickedImage.path;
      emit(UploadProfileImageState());
    }
  }

  Future<void> Logout(context) async {
    try {
      emit(LogOutLoadingState());
      await authRepo.logout();
      emit(LogOutSuccessState());
      NavigateAndFinish(context: context, screen: LoginScreen());
    } catch (e) {
      emit(LogOutErrorState(e.toString()));
    }
  }
}
