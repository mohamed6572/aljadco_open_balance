import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

T handleError<T>(Object e, T Function({bool isSuccess, num statusCode, String message}) creator) {
  if (e is DioException) {
    String? errorMessage;
    if (e.response?.data is Map) {
      errorMessage = e.response?.data['Message'];
    }
    errorMessage ??= e.message ?? 'Unknown error occurred';
    
    debugPrint('DioException caught: $errorMessage');
    
    return creator(
      isSuccess: false,
      statusCode: e.response?.statusCode ?? 400,
      message: errorMessage,
    );
  }
  return creator(
    isSuccess: false,
    statusCode: 500,
    message: e.toString(),
  );
}

class ApiError {
  final bool? isSuccess;
  final num? statusCode;
  final String? message;

  ApiError({
     this.isSuccess,
     this.statusCode,
     this.message,
  });


static  fromJson (Map<String, dynamic> json) {
    return ApiError(
      isSuccess: json['IsSuccess'] ?? false,
      statusCode: json['StatusCode'] ?? 400,
      message: json['Message'] ?? 'Unknown error',
    );
  }
}