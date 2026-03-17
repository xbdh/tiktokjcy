import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:tiktokjcy/common/common.dart';
import 'package:tiktokjcy/common/manager/session_manager.dart';

part 'app_state.dart';
part 'app_cubit.freezed.dart';
part 'app_cubit.g.dart';

class AppCubit extends HydratedCubit<AppState> {
  final SessionManager _sessionManager;

  AppCubit({required SessionManager sessionManager})
      : _sessionManager = sessionManager,
        super(AppState.initial()) {
    _init();
  }

  //final SessionManager _sessionManager;
  late final StreamSubscription<bool> _loginStatusSubscription;
  Stream<bool> get loginStatusStream => _sessionManager.loginStatusStream;
  Future<void> _init() async {
    final authUserId = await _sessionManager.getUserId();

    if (authUserId != null) {
      emit( state.copyWith(isAuthenticated: true, userId: authUserId));
      logI('AppCubit: Initialized with authenticated userId: $authUserId');
    } else {
      logI('AppCubit: Initialized with no authenticated user');
    }
    _loginStatusSubscription =
        _sessionManager.loginStatusStream.listen((isLoggedIn) {
          logI( 'AppCubit: Login status changed: isLoggedIn=$isLoggedIn, authUserId=$authUserId');
      emit(state.copyWith(isAuthenticated: isLoggedIn, userId: authUserId));
    });
  }

  void updateError(String? errorMessage) {
    emit(state.copyWith(errorMessage: errorMessage));
  }

  @override
  Future<void> close() {
    return super.close();
  }
  
  @override
  AppState? fromJson(Map<String, dynamic> json) {
    return AppState.fromJson(json);
  }
  
  @override
  Map<String, dynamic>? toJson(AppState state) {
    return state.toJson();
  }
}
