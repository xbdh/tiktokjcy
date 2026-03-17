import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';

part 'logInUserReq.freezed.dart';
part 'logInUserReq.g.dart';

@Freezed()
abstract class LogInUserReq with _$LogInUserReq {
  const factory LogInUserReq({
    required String fullname,
    required String identity,
    required String deviceToken,
    required LoginMethod loginMethod,
    required String device,
  }) = _LogInUserReq;



   factory LogInUserReq.fromJson(Map<String, dynamic> json) =>  _$LogInUserReqFromJson(json);

@override
  Map<String, dynamic> toJson() => toJson();
}