import 'package:bootx_app/core/services/network/api_constance.dart';
import 'package:bootx_app/core/services/shared_preferences/shared_pref_manger.dart';
import 'package:dio/dio.dart';

class ApiDioConfig {
  static Dio createDio(PrefManger prefManger) {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstance.baseUrl,
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = prefManger.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );

    return dio;
  }
}
