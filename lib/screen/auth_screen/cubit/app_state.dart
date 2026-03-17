part of 'app_cubit.dart';

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    required bool isAuthenticated,
    required String? userId,
    required String? errorMessage,
  }) = _AppState;
  factory AppState.initial() => AppState(
    isAuthenticated: false,
    userId: null,
    errorMessage: null,
  );


   
  factory AppState.fromJson(Map<String, Object?> json) => _$AppStateFromJson(json);

  @override
  Map<String, dynamic> toJson() => toJson();

}
