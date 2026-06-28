// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:user_app/core/cache/cache_helper.dart';
import 'package:user_app/core/cache/cache_keys.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';

class APIHelper {
  static final Dio _dio = Dio(BaseOptions(baseUrl: EndPoints.baseURL));

  static Future init() async {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print("--- Headers : ${options.headers.toString()}");
          print("--- endpoint : ${options.path.toString()}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print("--- Response : ${response.data.toString()}");
          return handler.next(response);
        },
        onError: (DioException error, handler) async {
          print("--- Error : ${error.response?.data.toString()}");

          try {
            if (error.response?.data != null &&
                error.response?.data is Map<String, dynamic>) {
              var errorResponse = error.response!.data as Map<String, dynamic>;

              if (errorResponse['message'].toString().contains(
                'Token has expired.',
              )) {
                final refreshToken = await CacheHelper.getValue(
                  CacheKeys.refreshToken,
                );

                var result = await _dio.post(
                  EndPoints.refreshToken,
                  options: Options(
                    headers: {'Authorization': 'Bearer $refreshToken'},
                  ),
                );

                var accessData = result.data as Map<String, dynamic>;

                await CacheHelper.setValue(
                  CacheKeys.accessToken,
                  accessData['accessToken'],
                );

                final options = error.requestOptions;
                if (options.data is FormData) {
                  final oldFormData = options.data as FormData;
                  final Map<String, dynamic> formMap = {};
                  for (var entry in oldFormData.fields) {
                    formMap[entry.key] = entry.value;
                  }
                  for (var file in oldFormData.files) {
                    formMap[file.key] = file.value;
                  }
                  options.data = FormData.fromMap(formMap);
                }

                final newToken = await CacheHelper.getValue(
                  CacheKeys.accessToken,
                );
                options.headers['Authorization'] = 'Bearer ${newToken ?? ''}';

                final response = await _dio.fetch(options);
                return handler.resolve(response);
              }
            }
          } catch (e) {
            print("--- Exception inside Interceptor: ${e.toString()}");
          }

          return handler.next(error);
        },
      ),
    );
  }

  static Future<String?> _getToken(bool sendRefreshToken) async {
    return await CacheHelper.getValue(
      sendRefreshToken ? CacheKeys.refreshToken : CacheKeys.accessToken,
    );
  }

  Future<ApiResponse> getRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
    bool isProtected = false,
    bool sendRefreshToken = false,
  }) async {
    String? token;
    if (isProtected) {
      token = await _getToken(sendRefreshToken);
    }
    try {
      var response = await _dio.get(
        endPoint,
        queryParameters: queryParameters,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
        options: Options(
          headers: {if (isProtected) 'Authorization': 'Bearer $token'},
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> postRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = false,
    bool isProtected = false,
    bool sendRefreshToken = false,
  }) async {
    String? token;
    if (isProtected) {
      token = await _getToken(sendRefreshToken);
    }
    try {
      var response = await _dio.post(
        endPoint,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
        options: Options(
          headers: {if (isProtected) 'Authorization': 'Bearer $token'},
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> putRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = true,
    bool isProtected = false,
    bool sendRefreshToken = false,
  }) async {
    String? token;
    if (isProtected) {
      token = await _getToken(sendRefreshToken);
    }
    try {
      var response = await _dio.put(
        endPoint,
        queryParameters: queryParameters,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
        options: Options(
          headers: {if (isProtected) 'Authorization': 'Bearer $token'},
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> deleteRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
    bool isProtected = true,
    bool sendRefreshToken = false,
  }) async {
    String? token;
    if (isProtected) {
      token = await _getToken(sendRefreshToken);
    }
    try {
      var response = await _dio.delete(
        endPoint,
        queryParameters: queryParameters,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
        options: Options(
          headers: {if (isProtected) 'Authorization': 'Bearer $token'},
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }

  Future<ApiResponse> patchRequest({
    required String endPoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    bool isFormData = false,
    bool isProtected = false,
    bool sendRefreshToken = false,
  }) async {
    String? token;
    if (isProtected) {
      token = await _getToken(sendRefreshToken);
    }
    try {
      var response = await _dio.patch(
        endPoint,
        queryParameters: queryParameters,
        data: isFormData && data != null ? FormData.fromMap(data) : data,
        options: Options(
          headers: {if (isProtected) 'Authorization': 'Bearer $token'},
        ),
      );
      return ApiResponse.fromResponse(response);
    } catch (e) {
      return ApiResponse.fromError(e);
    }
  }
}
