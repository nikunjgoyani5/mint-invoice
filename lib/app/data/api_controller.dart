import 'dart:convert';

import '../../exports.dart';
import '../theme/common_widget/common_snack_bar.dart';
import 'connectivity_check/connectivity.dart';
import 'interceptor/token_interceptor.dart';

class ApiController {
  static final ApiController _apiController = ApiController._internal();

  factory ApiController() {
    return _apiController;
  }

  ApiController._internal();

  static late Dio dio;

  static void init() {
    dio = Dio();
    // Local
    // dio.options.baseUrl = 'http://192.168.29.250:8000/api/';
    //Backend LocaL
    // dio.options.baseUrl = 'http://192.168.1.13:8000/api/';
    dio.options.baseUrl = Utils.isLive
        ? 'http://206.189.129.0:8000/api/'
        : 'http://159.65.146.101:8001/api/';
    dio.options.connectTimeout = 1.minutes;
    dio.options.receiveTimeout = 1.minutes;

    // add dio interceptor
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      request: true,
      requestHeader: true,
      responseHeader: true,
    ));

    // add dio interceptor for insert token on api call time
    dio.interceptors.add(TokenInterceptor());
  }

  // GET
  static Future<Response<T>?> get<T>(String path,
      {Map<String, dynamic>? queryParameters}) async {
    // if (NetworkConnectionService.isNetworkConnected) {
    try {
      return await dio.get<T>(path, queryParameters: queryParameters);
    } catch (e) {
      if (e is DioError) {
        if (e.response?.statusCode == 401) {
          await AuthRepository.logout();
          appController
              .showToast('Authorization token is expired Please Login again.');
        }
      }
      return Future.error(e);
    }
    // } else {
    //   return appController.showToast('No network connection');
    // showSnackBar(
    //     title: 'Connectivity!',
    //     message: 'No network connection',
    //     bgColor: AppColors.red);
    // }
  }

  // POST
  static Future<Response<T>?> post<T>(String path,
      {required Map<String, dynamic> data, bool isFormdata = true}) async {
    log('POST :- :- $data');
    if (networkConnectionServices.isNetworkConnected) {
      try {
        if (isFormdata) {
          return await dio.post<T>(path, data: FormData.fromMap(data));
        } else {
          return await dio.post<T>(path, data: json.encode(data));
        }
      } catch (e) {
        return Future.error(e);
      }
    } else {
      throw showSnackBar(
          title: 'Connectivity!',
          message: 'No network connection',
          bgColor: AppColors.red);
    }
  }

  // PATCH
  static Future<Response<T>?> patch<T>(
    String path, {
    Map<String, dynamic>? data,
    bool isFormdata = true,
  }) async {
    log('PATCH :- :- $data');
    if (networkConnectionServices.isNetworkConnected) {
      try {
        try {
          if (isFormdata) {
            return await dio.patch<T>(path, data: FormData.fromMap(data!));
          } else {
            return await dio.patch<T>(path, data: json.encode(data));
          }
        } catch (e) {
          return Future.error(e);
        }
      } catch (e) {
        return Future.error(e);
      }
    } else {
      throw showSnackBar(
          title: 'Connectivity!',
          message: 'No network connection',
          bgColor: AppColors.red);
    }
  }

  // DELETE
  static Future<Response<T>?> delete<T>(String path,
      {Map<String, dynamic>? data}) async {
    if (networkConnectionServices.isNetworkConnected) {
      try {
        return await dio.delete<T>(path, data: data);
      } catch (e) {
        return Future.error(e);
      }
    } else {
      throw showSnackBar(
          title: 'Connectivity!',
          message: 'No network connection',
          bgColor: AppColors.red);
    }
  }
}
