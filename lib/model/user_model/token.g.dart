// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Token _$TokenFromJson(Map<String, dynamic> json) => _Token(
      userId: json['userId'] as String?,
      authToken: json['authToken'] as String?,
      updatedAt: json['updatedAt'] as String?,
      createdAt: json['createdAt'] as String?,
      id: json['id'] as String?,
    );

Map<String, dynamic> _$TokenToJson(_Token instance) => <String, dynamic>{
      'userId': instance.userId,
      'authToken': instance.authToken,
      'updatedAt': instance.updatedAt,
      'createdAt': instance.createdAt,
      'id': instance.id,
    };
