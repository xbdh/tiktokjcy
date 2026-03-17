// api_response.dart
// 统一的 API 响应模型

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/response/pagination.dart';

part 'api_response.freezed.dart';
part 'api_response.g.dart';

/// 统一的 API 响应模型
/// 
@Freezed(genericArgumentFactories: true)
abstract class ApiResponse<T>  with _$ApiResponse<T> {
  const factory ApiResponse({
    required bool success,
    required int code,
    required String message,
    required T? data,
    String? error,
    Pagination? pagination,
    required DateTime timestamp,
    required String path,
  }) = _ApiResponse<T>;

 factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) => _$ApiResponseFromJson(json, fromJsonT);

}

