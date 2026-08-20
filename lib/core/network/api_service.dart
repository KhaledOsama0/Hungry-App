import 'package:dio/dio.dart';
import 'package:hungry1/core/network/api_exception.dart';
import 'package:hungry1/core/network/dio_client.dart';

class ApiService {
  final DioClient _dioClient = DioClient();

  /// CRUD Methods

  /// get

  Future<dynamic> getData(String endPoint) async {
    try {
      final response = await _dioClient.dio.get(endPoint);
      return response.data;
    } on DioException catch (e) {
      return ApiException.handleError(e);
    }
  }

  /// post

  Future<dynamic> postData(String endPoint, dynamic data) async {
    try {
      final response = await _dioClient.dio.post(endPoint, data: data);
      return response.data;
    } on DioException catch (e) {
      return ApiException.handleError(e);
    }
  }

  /// put

  Future<dynamic> putData(String endPoint, Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.dio.put(endPoint, data: data);
      return response.data;
    } on DioException catch (error) {
      return ApiException.handleError(error);
    }
  }

  ///Delete

  Future<dynamic> deleteData(String endPoint, Map<String, dynamic> data) async {
    try
    {
      final response=await _dioClient.dio.delete(endPoint,data: data);
      return response.data;
    } 
    on DioException catch (e)
    {
      return ApiException.handleError(e);
    }
  }
}
