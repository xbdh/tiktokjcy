
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'token.freezed.dart';
part 'token.g.dart';

@freezed
abstract class Token with _$Token {
  const factory Token({
    String? userId,
    String? authToken,
    String? updatedAt,
    String? createdAt,
    String? id,
  }) = _Token;
  
  factory Token.fromJson(Map<String, dynamic> json) => _$TokenFromJson(json);

  @override
  Map<String, dynamic> toJson() => toJson();

}