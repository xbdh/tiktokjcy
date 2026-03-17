part of 'forgot_password_bloc.dart';

@freezed
abstract class ForgotPasswordState with _$ForgotPasswordState {
  const factory ForgotPasswordState({
    required String email,
    required ForgotPasswordSubmissionStatus submissionStatus,
    required String emailValidationMessage,

  }) = _ForgotPasswordState;

   factory ForgotPasswordState.initial() => ForgotPasswordState(
    email: '',
    emailValidationMessage: '',
    submissionStatus: ForgotPasswordSubmissionStatus.idle,
  );

 //factory ForgotPasswordState.fromJson(Map<String, Object?> json) => _$ForgotPasswordStateFromJson(json);
}

@JsonEnum()
enum ForgotPasswordSubmissionStatus {
  /// [ForgotPasswordSubmissionStatus.initial] indicates that user has not yet
  /// submitted forgot password form.
  /// 
  @JsonValue('idle')
  idle,
  @JsonValue('loading')
  loading,
  @JsonValue('success')
  success,
  @JsonValue('failure')
  failure,
  @JsonValue('invalidEmail')
  invalidEmail,
  @JsonValue('userNotFound')
  userNotFound,
  @JsonValue('tooManyRequests')
  tooManyRequests;

  bool get isSuccess => this == ForgotPasswordSubmissionStatus.success;
  bool get isLoading => this == ForgotPasswordSubmissionStatus.loading;
  bool get isInvalidEmail => this == ForgotPasswordSubmissionStatus.invalidEmail;
  bool get isUserNotFound => this == ForgotPasswordSubmissionStatus.userNotFound;
  bool get isFailure => this == ForgotPasswordSubmissionStatus.failure;
  bool get isError => this == ForgotPasswordSubmissionStatus.failure || isTooManyRequests
      || isInvalidEmail || isUserNotFound;
  bool get isTooManyRequests => this == ForgotPasswordSubmissionStatus.tooManyRequests;
}

final forgotPasswordStatusMessage =
    <ForgotPasswordSubmissionStatus, SubmissionStatusMessage>{
  ForgotPasswordSubmissionStatus.failure: const SubmissionStatusMessage.genericError(),
  ForgotPasswordSubmissionStatus.tooManyRequests: const SubmissionStatusMessage(
    title: 'Too many requests.',
    description: 'Please try again later.',
  ),
  ForgotPasswordSubmissionStatus.invalidEmail: const SubmissionStatusMessage(
    title: 'Invalid email address.',
    description: 'Please enter a valid email address.',
  ),
  ForgotPasswordSubmissionStatus.userNotFound: const SubmissionStatusMessage(
    title: 'User not found.',
    description: 'Please enter a valid email address.',
  ),
};