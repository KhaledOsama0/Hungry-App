import 'package:dio/dio.dart';
import 'package:hungry1/core/network/api_error.dart';
import 'package:hungry1/core/network/api_exception.dart';
import 'package:hungry1/core/network/api_service.dart';
import 'package:hungry1/core/utils/shared_pref.dart';
import 'package:hungry1/features/auth/auth_data/user_model.dart';

class AuthRepo {
  final ApiService apiService = ApiService();
  bool isGuest = false;
  UserModel? _currentUser;

  /// Login
  Future<UserModel?> login(String email, String password) async {
    try {
      final response = await apiService.postData('auth/local', {
        "identifier": email,
        "password": password,
      });

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final data = response["data"];

        if (data == null) {
          throw ApiError(message: response["message"] ?? "Login Failed");
        }

        final user = UserModel.fromJson(data);

        if (user.token != null && user.token!.isNotEmpty) {
          await SharedPrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        _currentUser = user;
        return user;
      }

      throw ApiError(message: "Unexpected Error From Server");
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
/// Sign Up
  Future<UserModel?> signUp(String name, String email, String password) async {
    try {
      final response = await apiService.postData('register', {
        'name': name,
        'email': email,
        'password': password,
      });
      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.parse(code);
        final data = response['data'];

        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "UnKnown error");
        }
        final user = UserModel.fromJson(data);
        if (user.token != null) {
          await SharedPrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        _currentUser = user;
        return user;
      } else {
        throw ApiError(message: "UnExpected Error From Server");
      }
    } on DioException catch (error) {
      throw ApiException.handleError(error);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
///getProfile
  Future<UserModel?> getProfileData() async {
    try {
      final token = await SharedPrefHelper.getToken();
      if (token == null || token=='guest') {
        return null; // User is not logged in or is a guest
      }
      final response = await apiService.getData('profile');
      final user= UserModel.fromJson(response['data']);
      _currentUser=user;
      return user;
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
/// UpdateProfile
  Future<UserModel?> updateProfileDatat({
    required String name,
    required String email,
    required String visa,
    required String address,
    String? image,
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'email': email,
        'Visa': visa,
        if (image != null && image.isNotEmpty)
          'image': await MultipartFile.fromFile(image, filename: 'image.jpg'),
        'address': address,
      });

      final response = await apiService.postData('update-profile', formData);
      print(response);
      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final code = response['code'];
        final coder = int.parse(code);
        final data = response['data'];

        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg ?? "UnKnown error");
        }

        data.forEach((key, value) {
          print("$key = ${value.runtimeType} = $value");
        });

        final user = UserModel.fromJson(data);
        _currentUser=user;
        return user;
      }
    } on DioException catch (error) {
      throw ApiException.handleError(error);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<void> logout() async {
    try {
      await apiService.postData('logout', {});
      await SharedPrefHelper.clearToken();
      _currentUser = null;
      isGuest=true;
    } on DioException catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
  Future<void> setGuestMode()async {
    isGuest = true;
    _currentUser = null;
    await SharedPrefHelper.saveToken('guest');
  }

  Future<UserModel?> autoLogin()async {
    try {
      final token = await SharedPrefHelper.getToken();
      if (token != null && token != 'guest') {
        final user = await getProfileData();
        if (user != null) {
          _currentUser = user;
          isGuest = false;
        } else {
          isGuest = true;
          _currentUser = null;
        }
      } else {
        isGuest = true;
        _currentUser = null;
      }
    } catch (e) {
      isGuest = true;
      _currentUser = null;
    }
  }
  UserModel? get currentUser=> _currentUser;
  bool get isLoggedIn => _currentUser != null && !isGuest;
}
