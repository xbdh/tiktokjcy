import 'dart:io';

import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:retrofit/retrofit.dart';
import 'package:tiktokjcy/common/service/api_endpoints.dart';
import 'package:tiktokjcy/common/service/request/logInUserReq.dart';
import 'package:tiktokjcy/common/service/response/api_response.dart';
import 'package:tiktokjcy/common/service/service.dart';
import 'package:tiktokjcy/model/user_model/user.dart';

part 'rest_dio_client.g.dart';

@RestApi()
abstract class RestDioClient {
  factory RestDioClient(Dio dio, {String? baseUrl}) = _RestDioClient;

  @GET('/task')
  Future<List<Task>> getTasks();

  @POST(LoginInUserUrl)
  Future<ApiResponse<User>> logInUser(@Body() LogInUserReq logInUserReq);

  @POST(FetchUserDetailsUrl)
  Future<ApiResponse<User>> fetchUserDetails(
    @Body() FetchUserDetailsReq fetchUserDetailsReq,
    @Header('auth-token') String? token);

   @POST(FileUploadUrl)
   Future<ApiResponse<User>> createNewTaskFromFile(@Part() File file,@Header('auth-token') String? token);
    
}

@JsonSerializable()
class Task {
  const Task({this.id, this.name, this.avatar, this.createdAt});

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);

  final String? id;
  final String? name;
  final String? avatar;
  final String? createdAt;

  Map<String, dynamic> toJson() => _$TaskToJson(this);
}