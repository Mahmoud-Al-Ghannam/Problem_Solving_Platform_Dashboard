import 'package:dio/dio.dart';
import 'package:problem_solving_dashboard/constants.dart';
import 'package:problem_solving_dashboard/services/local_storage_service.dart';

class DioFactory {
  // static Future<Dio> createDioSP(LocalStorageService sharedPreferencesService) async {
  //   Dio dio = Dio();
  //   dio.options.baseUrl = Constants.baseUrl;
  //   dio.options.headers['Content-Type'] = 'application/json';
  //   String? token = await sharedPreferencesService.restoreJWT();
  //   if (token != null) {
  //     dio.options.headers["Authorization"] = "Bearer $token";
  //   }
  //   return dio;
  // }

  static Dio createDioToken(String token) {
    Dio dio = Dio();
    dio.options.baseUrl = Constants.baseUrl;
    dio.options.headers['Content-Type'] = 'application/json';
    dio.options.headers["Authorization"] = "Bearer $token";
    return dio;
  }

  static Dio createDio() {
    Dio dio = Dio();
    dio.options.baseUrl = Constants.baseUrl;
    dio.options.headers['Content-Type'] = 'application/json';
    return dio;
  }
}
