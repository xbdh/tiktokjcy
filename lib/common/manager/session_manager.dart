import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiktokjcy/model/user_model/token.dart';
import 'package:tiktokjcy/model/user_model/user.dart';

class SessionManager {
   SessionManager ({
    required SharedPreferencesAsync sharedPreferences,
  }) : _sharedPreferencesAsync = sharedPreferences;
  // Singleton instance
  final SharedPreferencesAsync _sharedPreferencesAsync;

  final StreamController<bool> _loginStatusController =
      StreamController<bool>.broadcast();
  Stream<bool> get loginStatusStream => _loginStatusController.stream;

      
  Future<void> setAuthToken(Token? token) async {
    final tokenJson = token?.toJson() ;
    final tokenString = jsonEncode(tokenJson);
    await _sharedPreferencesAsync.setString(SessionKeys.authToken.title, tokenString);
  }
  Future<Token?> getAuthToken() async {
    final tokenString = await _sharedPreferencesAsync.getString(SessionKeys.authToken.title);
    if (tokenString != null) {
      final tokenMap = jsonDecode(tokenString) as Map<String, dynamic>;
      return Token.fromJson(tokenMap);
    }
    return null;
  }

  // set  Password
  Future<void> setPassword(String password) async {
    await _sharedPreferencesAsync.setString(SessionKeys.password.title, password);
  } 
  Future<String?> getPassword() async {
    return await _sharedPreferencesAsync.getString(SessionKeys.password.title);
  }

  //set User
  Future<void> setUser(User? user) async {
    final userJson = user?.toJson();
    final userString = jsonEncode(userJson);
    await _sharedPreferencesAsync.setString(SessionKeys.user.title, userString);
  }
  Future<Map<String, dynamic>?> getUser() async {
    final userString = await _sharedPreferencesAsync.getString(SessionKeys.user.title);
    if (userString != null) {
      return jsonDecode(userString) as Map<String, dynamic>;
    }
    return null;
  }

  // set isLogin
  Future<void> setIsLogin(bool isLogin) async {
    await _sharedPreferencesAsync.setBool(SessionKeys.isLogin.title, isLogin);
    _loginStatusController.add(isLogin);
  }
  Future<bool?> getIsLogin() async {
    return _sharedPreferencesAsync.getBool(SessionKeys.isLogin.title) ;
  }


  // get userId
  Future<String?> getUserId() async {
    final user = await getUser();
    if (user != null && user.containsKey('id')) {
      return user['id'] as String?;
    }
    return null;

  // Add your session management methods and properties here
}

// logout
  Future<void> logout() async {
    await _sharedPreferencesAsync.remove(SessionKeys.isLogin.title);
    await _sharedPreferencesAsync.remove(SessionKeys.user.title);
    await _sharedPreferencesAsync.remove(SessionKeys.authToken.title);
    await _sharedPreferencesAsync.remove(SessionKeys.password.title);
    _loginStatusController.add(false);
  }
}

enum SessionKeys {
  isLogin,
  shouldOpenEULA,
  fallbackLang,
  lang,
  setting,
  user,
  authToken,
  password,
  notifyCount;

 String get title {
    switch (this) {
      case SessionKeys.isLogin:
        return 'login';
      case SessionKeys.shouldOpenEULA:
        return 'shouldOpenEULA';
      case SessionKeys.fallbackLang:
        return 'fallbackLang';
      case SessionKeys.lang:
        return 'lang';
      case SessionKeys.setting:
        return 'setting';
      case SessionKeys.user:
        return 'user';
      case SessionKeys.authToken:
        return 'auth_token';
      case SessionKeys.password:
        return 'password';
      case SessionKeys.notifyCount:
        return 'notifyCount';
    }
  }
}