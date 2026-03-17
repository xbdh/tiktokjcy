// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_cubit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppState _$AppStateFromJson(Map<String, dynamic> json) => _AppState(
      isAuthenticated: json['isAuthenticated'] as bool,
      userId: json['userId'] as String?,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$AppStateToJson(_AppState instance) => <String, dynamic>{
      'isAuthenticated': instance.isAuthenticated,
      'userId': instance.userId,
      'errorMessage': instance.errorMessage,
    };
