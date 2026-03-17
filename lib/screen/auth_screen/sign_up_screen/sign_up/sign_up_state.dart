part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    required String fullname,
    required String email,
    required String password,

    required SignUpSubmissionStatus submissionStatus,
    required String fullnameValidationMessage,
    required String emailValidationMessage,
    required String passwordValidationMessage,
    required bool showPassword,
    String? avatarUrl,
  }) = _SignUpState;

   factory SignUpState.initial() => SignUpState(
    fullname: '',
    email: '',
    password: '',
    submissionStatus: SignUpSubmissionStatus.idle,
    fullnameValidationMessage: '',
    emailValidationMessage: '',
    passwordValidationMessage: '',
    showPassword: false,
    avatarUrl: null,
  );

 // factory SignUpState.fromJson(Map<String, Object?> json) => _$SignUpStateFromJson(json);
  

  
}

/// Defines possible signup submission statuses. It is used to manipulate with
/// state, using Bloc, according to state. Therefore, when [success] we
/// can simply navigate user to main page and such.
@JsonEnum()
enum SignUpSubmissionStatus {
  /// [SignUpSubmissionStatus.idle] indicates that user has not yet submitted
  /// signup form.
  @JsonValue('idle')
  idle,

  /// [SignUpSubmissionStatus.inProgress] indicates that user has submitted
  /// signup form and is currently waiting for response from backend.
  @JsonValue('inProgress')
  inProgress,

  /// [SignUpSubmissionStatus.success] indicates that user has successfully
  /// submitted signup form and is currently waiting for response from backend.
  @JsonValue('success')
  success,

  /// [SignUpSubmissionStatus.emailAlreadyRegistered] indicates that email,
  /// provided by user, is occupied by another one in database.
  @JsonValue('emailAlreadyRegistered')
  emailAlreadyRegistered,

  /// [SignUpSubmissionStatus.weakPassword] indicates that user had no internet
  @JsonValue('weakPassword')
  weakPassword,
  /// [SignUpSubmissionStatus.invalidEmail] indicates that user had no internet

  @JsonValue('invalidEmail')
  invalidEmail,
  
  /// [SignUpSubmissionStatus.inProgress] indicates that user had no internet
  /// connection during network request.
  @JsonValue('networkError')
  networkError,

  /// [SignUpSubmissionStatus.error] indicates something went wrong when user
  /// tried to sign up.
  @JsonValue('error')
  error;

  bool get isSuccess => this == SignUpSubmissionStatus.success;
  bool get isLoading => this == SignUpSubmissionStatus.inProgress;
  bool get isEmailRegistered =>
      this == SignUpSubmissionStatus.emailAlreadyRegistered;
  bool get isWeakPassword => this == SignUpSubmissionStatus.weakPassword;
  bool get isInvalidEmail => this == SignUpSubmissionStatus.invalidEmail;
  bool get isNetworkError => this == SignUpSubmissionStatus.networkError;
  bool get isError =>
      this == SignUpSubmissionStatus.error ||
      isNetworkError ||
      isEmailRegistered  || isWeakPassword || isInvalidEmail;
}



final signupSubmissionStatusMessage =
    <SignUpSubmissionStatus, SubmissionStatusMessage>{
  SignUpSubmissionStatus.emailAlreadyRegistered: const SubmissionStatusMessage(
    title: 'User with this email already exists.',
    description: 'Try another email address.',
  ),
  SignUpSubmissionStatus.weakPassword: const SubmissionStatusMessage(
    title: 'Password is too weak.',
    description: 'Try another password.',
  ),
  SignUpSubmissionStatus.invalidEmail: const SubmissionStatusMessage(
    title: 'Invalid email address.',
    description: 'Try another email address.',
  ),
  SignUpSubmissionStatus.error: const SubmissionStatusMessage.genericError(),
  SignUpSubmissionStatus.networkError:
      const SubmissionStatusMessage.networkError(),
  SignUpSubmissionStatus.success: const SubmissionStatusMessage(
    title: 'User successfully created!',
    description: 'You can now log in.',
  ),
};
