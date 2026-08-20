import 'package:dio/dio.dart';
import 'package:hungry1/core/utils/shared_pref.dart';

class DioClient {
  final Dio _dio=Dio(
    BaseOptions(baseUrl:'https://hungry-api-production.up.railway.app/api/',
    headers: {
      'Accept':'application/json'
    },
    )
  );
  DioClient()
  {
    _dio.interceptors.add (
      InterceptorsWrapper(onRequest: (options,hanldler)async{
        final token=await SharedPrefHelper.getToken();
        if (token!=null&& token.isNotEmpty&& token!="guest")
        {
          options.headers["Authorization"]="Bearer $token";
        }
        return hanldler.next(options);

      })
    );
  }
  Dio get dio=>_dio;

}