part of 'change_password_bloc.dart';

@freezed
abstract class ChangePasswordState with _$ChangePasswordState {
  // const factory ChangePasswordState.initial() = Initial;
  // const factory ChangePasswordState.loadInProgress() = LoadInProgress;

  const factory ChangePasswordState({
    required ChangePasswordSubmissionStatus status,
    required String password,
    required String otp,
    required bool showPassword,
    required String passwordValidationMessage,
    required String otpValidationMessage,
  }) = _ChangePasswordState;

  factory ChangePasswordState.initial() => ChangePasswordState(
    status: ChangePasswordSubmissionStatus.idle,
    password: '',
    otp: '',
    showPassword: false,
    passwordValidationMessage: '',
    otpValidationMessage: '',
  );
  //factory ChangePasswordState.fromJson(Map<String, Object?> json) => _$ChangePasswordStateFromJson(json);
}

@JsonEnum()
enum ChangePasswordSubmissionStatus {
  /// [ChangePasswordStatus.idle] indicates that user has not yet submitted
  /// change password form.
  @JsonValue('idle')
  idle,
  @JsonValue('loading')
  loading,
  @JsonValue('success')
  success,
  @JsonValue('failure')
  failure,
  @JsonValue('invalid-action-code')
  invalidActionCode,
  @JsonValue('weak-password')
  weakPassword,
  @JsonValue('user-not-found')
  userNotFound,
  @JsonValue('expired-action-code')
  expiredActionCode;


  bool get isSuccess => this == ChangePasswordSubmissionStatus.success;
  bool get isLoading => this == ChangePasswordSubmissionStatus.loading;
  bool get isInvalidActionCode  => this  ==ChangePasswordSubmissionStatus.invalidActionCode;
  bool get isWeakPassword  => this == ChangePasswordSubmissionStatus.weakPassword;
  bool get isUserNotFound  => this == ChangePasswordSubmissionStatus.userNotFound;
  bool get isExpiredActionCode  => this  == ChangePasswordSubmissionStatus.expiredActionCode;
  bool get isError => this == ChangePasswordSubmissionStatus.failure
      || isInvalidActionCode || isWeakPassword || isUserNotFound || isExpiredActionCode;
}


final changePasswordStatusMessage =
    <ChangePasswordSubmissionStatus, SubmissionStatusMessage>{
  ChangePasswordSubmissionStatus.failure: const SubmissionStatusMessage.genericError(),
  ChangePasswordSubmissionStatus.expiredActionCode: const SubmissionStatusMessage(
    title: 'Expired Action Code',
   description: 'The action code has expired. Please request a new one.',
  ),
  ChangePasswordSubmissionStatus.invalidActionCode: const SubmissionStatusMessage(
    title: 'Invalid Action Code',
    description: 'The action code is wrong. Please enter right one.',
  ),
  ChangePasswordSubmissionStatus.weakPassword: const SubmissionStatusMessage(
    title: 'Weak Password',
    description: 'The password is too weak. Please use a stronger one.',
  ),
  ChangePasswordSubmissionStatus.userNotFound: const SubmissionStatusMessage(
    title: 'User Not Found',
    description: 'The user with this email was not found.',
  ),

};