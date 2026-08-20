abstract class AuthStates{}
class InitialLoginState extends AuthStates{}
class ChangePassIcon extends AuthStates{}
class ChangeConfirmPassIcon extends AuthStates{}
class CounterPlusState extends AuthStates{}
class CounterMinusState extends AuthStates{}

class UploadProfileImageState extends AuthStates{}


class LoginLoadingState extends AuthStates{}
class LoginSuccessState extends AuthStates{}
class LoginErrorState extends AuthStates{
  final String er;
  LoginErrorState(this.er);
}
class RegisterLoadingState extends AuthStates{}
class RegisterSuccessState extends AuthStates{}
class RegisterErrorState extends AuthStates{
  final String er;
  RegisterErrorState(this.er);
}

class ProfileLoadingState extends AuthStates{}
class ProfileSuccessState extends AuthStates{}
class ProfileErrorState extends AuthStates{
  final String er;
  ProfileErrorState(this.er);
}

class UpdateProfileLoadingState extends AuthStates{}
class UpdateProfileSuccessState extends AuthStates{}
class UpdateProfileErrorState extends AuthStates{
  final String er;
  UpdateProfileErrorState(this.er);
}

class LogOutLoadingState extends AuthStates{}
class LogOutSuccessState extends AuthStates{}
class LogOutErrorState extends AuthStates{
  final String er;
  LogOutErrorState(this.er);
}

