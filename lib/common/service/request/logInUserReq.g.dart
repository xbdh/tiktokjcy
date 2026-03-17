// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'logInUserReq.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LogInUserReq _$LogInUserReqFromJson(Map<String, dynamic> json) =>
    _LogInUserReq(
      fullname: json['fullname'] as String,
      identity: json['identity'] as String,
      deviceToken: json['deviceToken'] as String,
      loginMethod: $enumDecode(_$LoginMethodEnumMap, json['loginMethod']),
      device: json['device'] as String,
    );

Map<String, dynamic> _$LogInUserReqToJson(_LogInUserReq instance) =>
    <String, dynamic>{
      'fullname': instance.fullname,
      'identity': instance.identity,
      'deviceToken': instance.deviceToken,
      'loginMethod': _$LoginMethodEnumMap[instance.loginMethod]!,
      'device': instance.device,
    };

const _$LoginMethodEnumMap = {
  LoginMethod.email: 'email',
  LoginMethod.google: 'google',
  LoginMethod.apple: 'apple',
};
