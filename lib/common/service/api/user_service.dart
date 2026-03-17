import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:image_picker/image_picker.dart';
import 'package:tiktokjcy/common/manager/session_manager.dart';
import 'package:tiktokjcy/common/service/api/dio_client.dart';
import 'package:tiktokjcy/common/service/api/rest_dio_client.dart';
import 'package:tiktokjcy/common/service/request/logInUserReq.dart';
import 'package:tiktokjcy/common/service/service.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/model/user_model/user.dart';

enum LoginMethod {
  email,
  google,
  apple;

  String title() {
    switch (this) {
      case LoginMethod.email:
        return 'email';
      case LoginMethod.google:
        return 'google';
      case LoginMethod.apple:
        return 'apple';
    }
  }
}

class UserService {
  const UserService({
    required RestDioClient restDioClient,
    required SessionManager sessionManager,
  })  : _restDioClient = restDioClient,
        _sessionManager = sessionManager;

  //final DioClient _dioClient;
  final RestDioClient _restDioClient;
  final SessionManager _sessionManager;

  Future<User?> logInUser({
    required String identity,
    required LoginMethod loginMethod,
    String? fullName,
    String? deviceToken,
  }) async {
    final req = LogInUserReq(
      fullname: fullName ?? '',
      identity: identity,
      deviceToken: deviceToken ?? '',
      device: Platform.isAndroid ? 'Android' : 'iOS',
      loginMethod: loginMethod,
    );
    try {
      final response = await _restDioClient.logInUser(req);
      if (response.success && response.data != null) {
        final user = response.data!;
        logI('User logIn  with identity: $identity ');

        Future.delayed(const Duration(microseconds: 100), () async {
          await _sessionManager.setUser(user);
          await _sessionManager.setAuthToken(user.token);
          await _sessionManager.setIsLogin(true);
        });
        return user;
      } else {
        throw Exception('Failed to log in user: ${response.message}');
      }
    } catch (e) {
      logE('Backend error in logInUser fn: $e');
      rethrow;
    }
  }

  // Sign Up
  Future<User?> signUpUser({
    required String identity,
    required LoginMethod loginMethod,
    String? fullName,
    String? deviceToken,
  }) async {
    final req = LogInUserReq(
      fullname: fullName ?? '',
      identity: identity,
      deviceToken: deviceToken ?? '',
      device: Platform.isAndroid ? 'Android' : 'iOS',
      loginMethod: loginMethod,
    );
    try {
      final response = await _restDioClient.logInUser(req);
      if (response.success && response.data != null ) {
        final user = response.data!;
        logI('User signUp up with identity: $identity ');

        Future.delayed(const Duration(microseconds: 100), () async {
         await _sessionManager.setUser(user);
          await _sessionManager.setAuthToken(user.token);
          //_sessionManager.setIsLogin(true);
        });
        return user;
      } else {
        throw Exception('Failed to sign up user: ${response.message}');
      }
    } catch (e) {
      logE('Backend error in signUpUser fn: $e');
      rethrow;
    }
  }

  Future<void> test() async {
    final res = await _restDioClient
        .logInUser(LogInUserReq(
          fullname: 'Test User',
          identity: 'test_identity',
          deviceToken: 'test_device_token',
          loginMethod: LoginMethod.email,
          device: Platform.isAndroid ? 'Android' : 'iOS',
        ))
        .then((value) => value.toString())
        .catchError((error) {
      logE('Error logging in test user: $error');
      throw error is Object ? error : Exception(error.toString());
    });

    logI('Test user logged in successfully: $res');
  }

  Future<User?> fetchUserDetails(String? userId, Function()? onError) async {
    final idFromSession = await _sessionManager.getUserId();
    final  token = await _sessionManager.getAuthToken();
    final authToken = token?.authToken;
    //final id = userId ?? idFromSession;
    try {
      final response = await _restDioClient.fetchUserDetails(
        FetchUserDetailsReq(userId: userId ?? idFromSession!),
        authToken 
      );
      if (response.success && response.data != null) {
        await _sessionManager.setUser(response.data!);

        return response.data!;
      } else {
        onError?.call();
        
      }
    } catch (e) {
      logE('Error fetching user details: $e');
      rethrow;
    }
    return null;
  }

  Future<User?> getUserFromSession() async {
    final userMap = await _sessionManager.getUser();
    if (userMap != null) {
      return User.fromJson(userMap);
    }
    return null;
  }

Future<User?> updateUserDetails(
      {File? profilePhoto,
      String? fullname,
      String? userName,
      String? bio,
      String? email,
      String? phoneNumber,
      int? mobileCountryCode,
      String? countryCode,
      String? country,
      String? appLanguage,
      bool? showMyFollowing,
      bool? receiveMessage,
      bool? notifyPostLike,
      bool? notifyPostComment,
      bool? notifyFollow,
      bool? notifyMention,
      bool? notifyGiftReceived,
      bool? notifyChat,
      List<int>? savedMusicIds,
      double? lat,
      double? lon,
      String? whoCanSeePost,
      String? appLastUsed,
      String? region,
      String? regionName,
      String? timezone,
      int? isVerify}) async {

        //convert XFile to File
        File? file;
        if(profilePhoto != null){
          file = File(profilePhoto.path);
        }
        final token = await _sessionManager.getAuthToken();
        final authToken = token?.authToken;
        if(file != null){
          try{
            await _restDioClient.createNewTaskFromFile(file,authToken);
            logI('File uploaded successfully');
          }catch(e){
            logE('Error uploading file: $e');
          }
        }
        return null;
      }

}
