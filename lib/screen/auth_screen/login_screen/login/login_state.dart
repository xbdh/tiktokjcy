part of 'login_bloc.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    //required String fullname,
    required String email,
    required String password,

    required LogInSubmissionStatus submissionStatus,
    required String emailValidationMessage,
    required String passwordValidationMessage,
    required bool showPassword,
    //String? avatarUrl,
  }) = _LoginState;
   factory LoginState.initial() => LoginState(
    email: '',
    password: '',
    submissionStatus: LogInSubmissionStatus.idle,
    emailValidationMessage: '',
    passwordValidationMessage: '',
    showPassword: false,
    
  );
  //factory LoginState.fromJson(Map<String, Object?> json) => _$LoginStateFromJson(json);
}


/// [LoginErrorMessage] is a type alias for [String] that is used to indicate
/// error message, that will be shown to user, when he will try to submit login
/// form, but there is an error occurred. It is used to show user, what exactly
/// went wrong.
typedef LoginErrorMessage = String;

/// [LoginState] submission status, indicating current state of user login
/// process.
@JsonEnum()
enum LogInSubmissionStatus {
  /// [LogInSubmissionStatus.idle] indicates that user has not yet submitted
  /// login form.
  @JsonValue('idle')
  idle,

  /// [LogInSubmissionStatus.loading] indicates that user has submitted
  /// login form and is currently waiting for response from backend.
  @JsonValue('InProgress')
  inProgress,

  /// [LogInSubmissionStatus.googleAuthInProgress] indicates that user has
  /// submitted login with google.
  @JsonValue('googleAuthInProgress')
  googleAuthInProgress,

  /// [LogInSubmissionStatus.githubAuthInProgress] indicates that user has
  /// submitted login with github.
  @JsonValue('githubAuthInProgress')
  githubAuthInProgress,

  @JsonValue('appleAuthInProgress')
  

  /// [LogInSubmissionStatus.success] indicates that user has successfully
  /// submitted login form and is currently waiting for response from backend.
  @JsonValue('success')
  success,

  /// [LogInSubmissionStatus.invalidCredentials] indicates that user has
  /// submitted login form with invalid credentials.
  @JsonValue('invalidCredentials')
  invalidCredentials,

  /// [LogInSubmissionStatus.userNotFound] indicates that user with provided
  /// credentials was not found in database.
  @JsonValue('userNotFound')
  userNotFound,

  /// [LogInSubmissionStatus.loading] indicates that user has no internet
  /// connection,during network request.
  @JsonValue('networkError')
  networkError,

  /// [LogInSubmissionStatus.error] indicates that something unexpected happen.
  @JsonValue('error')
  error,

  /// [LogInSubmissionStatus.googleLogInFailure] indicates that some went
  /// wrong during google login process.
  @JsonValue('googleLogInFailure')
  googleLogInFailure;

  bool get isSuccess => this == LogInSubmissionStatus.success;
  bool get isLoading => this == LogInSubmissionStatus.inProgress ||
      this == LogInSubmissionStatus.googleAuthInProgress ||
      this == LogInSubmissionStatus.githubAuthInProgress;
  bool get isGoogleAuthInProgress =>
      this == LogInSubmissionStatus.googleAuthInProgress;
  bool get isGithubAuthInProgress =>
      this == LogInSubmissionStatus.githubAuthInProgress;
  bool get isInvalidCredentials =>
      this == LogInSubmissionStatus.invalidCredentials;
  bool get isNetworkError => this == LogInSubmissionStatus.networkError;
  bool get isUserNotFound => this == LogInSubmissionStatus.userNotFound;
  bool get isError =>
      this == LogInSubmissionStatus.error ||
      isUserNotFound ||
      isNetworkError ||
      isInvalidCredentials;
}

final loginSubmissionStatusMessage =
    <LogInSubmissionStatus, SubmissionStatusMessage>{
  LogInSubmissionStatus.error: const SubmissionStatusMessage.genericError(),
  LogInSubmissionStatus.networkError:
      const SubmissionStatusMessage.networkError(),
  LogInSubmissionStatus.invalidCredentials: const SubmissionStatusMessage(
    title: 'Email and/or password are incorrect.',
  ),
  LogInSubmissionStatus.userNotFound: const SubmissionStatusMessage(
    title: 'User with this email not found!',
    description: 'Try to sign up.',
  ),
  LogInSubmissionStatus.googleLogInFailure: const SubmissionStatusMessage(
    title: 'Google login failed!',
    description: 'Try again later.',
  ),
};