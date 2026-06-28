// ignore_for_file: avoid_print

import 'package:dio/dio.dart';

class ApiResponse {
  final bool status;
  final int statusCode;
  final dynamic data;
  final String message;

  ApiResponse({
    required this.status,
    required this.statusCode,
    this.data,
    required this.message,
  });

  // Factory method to handle Dio responses
  factory ApiResponse.fromResponse(Response response) {
    bool isSuccess = response.statusCode == 200 || response.statusCode == 201;

    // 💡 تعديل ذكي: لو نجح والـ message مش موجودة يكتب Success، لو فشل يكتب An error occurred
    String msg = "An error occurred.";
    if (response.data is Map<String, dynamic>) {
      msg =
          response.data["message"] ??
          (isSuccess ? "Success" : "An error occurred.");
    } else {
      msg = isSuccess ? "Success" : "An error occurred.";
    }

    return ApiResponse(
      status: isSuccess,
      statusCode: response.statusCode ?? 500,
      data: response.data,
      message: msg,
    );
  }

  // Factory method to handle Dio or other exceptions
  factory ApiResponse.fromError(dynamic error) {
    print(
      "--- 💥 ACTUAL ERROR CAUGHT: ${error.toString()}",
    ); // 👈 هيطبع لك الخطأ الحقيقي في الـ Console

    if (error is DioException) {
      return ApiResponse(
        status: false,
        data: error.response?.data,
        statusCode: error.response != null
            ? error.response!.statusCode ?? 500
            : 500,
        message: _handleDioError(error),
      );
    } else {
      // 💡 تعديل جوهري: خليه يرجع الـ error.toString() عشان تشوفيه في السناك بار وتعرفي إيه اللي ضرب بالظبط!
      return ApiResponse(
        status: false,
        statusCode: 500,
        message: "App Error: ${error.toString()}",
      );
    }
  }

  static String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout, please try again.";
      case DioExceptionType.sendTimeout:
        return "Send timeout, please check your internet.";
      case DioExceptionType.receiveTimeout:
        return "Receive timeout, please try again later.";
      case DioExceptionType.badResponse:
        return _handleServerError(error.response);
      case DioExceptionType.cancel:
        return "Request was cancelled.";
      case DioExceptionType.connectionError:
        return "No internet connection.";
      default:
        return "Unknown error occurred.";
    }
  }

  static String _handleServerError(Response? response) {
    if (response == null) return "No response from server.";
    if (response.data is Map<String, dynamic>) {
      if (response.data["message"] != null) {
        return response.data["message"];
      }
      return "Server error without message.";
    }
    return "Server error: ${response.statusMessage}";
  }
}
