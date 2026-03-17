
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fetchUserDetailsReq.freezed.dart';
part 'fetchUserDetailsReq.g.dart';

@freezed
abstract class FetchUserDetailsReq with _$FetchUserDetailsReq {
  const factory FetchUserDetailsReq({required String   userId}) = _FetchUserDetailsReq;

  factory FetchUserDetailsReq.fromJson(Map<String, dynamic> json) => _$FetchUserDetailsReqFromJson(json);

  @override
  Map<String, dynamic> toJson() => toJson();

}