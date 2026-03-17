import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:tiktokjcy/common/manager/session_manager.dart';

class IsLoginCubit extends HydratedCubit<bool> {
  IsLoginCubit({
    required SessionManager sessionManager,
  })  : _sessionManager = sessionManager,
        super(false) {
    _init();
  }
  @override
  bool fromJson(Map<String, dynamic> json) => json['value'] as bool;

  @override
  Map<String, bool> toJson(bool state) => { 'value': state };
  final SessionManager _sessionManager;
  late final StreamSubscription<bool> _loginStatusSubscription;

  Stream<bool> get loginStatusStream => _sessionManager.loginStatusStream;
  Future<void> _init() async {
    _loginStatusSubscription =
        _sessionManager.loginStatusStream.listen((isLoggedIn) {
      emit(isLoggedIn);
    });

    void setLoginStatus(bool isLoggedIn) {
      emit(isLoggedIn);
    }
  }

  @override
  Future<void> close() {
    _loginStatusSubscription.cancel();
    return super.close();
  }
}
