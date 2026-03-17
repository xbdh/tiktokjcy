import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/common/utilities/logger.dart';
import 'package:tiktokjcy/model/user_model/user.dart' as tiktokuser;
import 'package:tiktokjcy/screen/auth_screen/auth_exception.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/email.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/password.dart';
import 'package:tiktokjcy/screen/auth_screen/submission_status_message.dart';

part 'login_state.dart';
part 'login_event.dart';
part 'login_bloc.freezed.dart';
//part 'login_bloc.g.dart';
class LoginBloc extends Bloc<LoginEvent,LoginState>{
  LoginBloc(
    {required UserService userService,
    required FirebaseAuth firebaseAuth,}
  ) : _userService = userService,
        _firebaseAuth = firebaseAuth,
  super( LoginState.initial()){
    on<EmailChanged>(_onEmailChanged);
    on<EmailUnfocused>(_onEmailUnfocused);
    on<PasswordChanged>(_onPasswordChanged);
    on<PasswordUnfocused>(_onPasswordUnfocused);

    on<PasswordVisibilityToggled>(_onPasswordVisibilityToggled);
    on<Reset>(_onReset);
    on<Login>(_onLogin);
    on<LoginGoogle>(_onLoginGoogle);
    on<LoginApple>(_onLoginApple);
    on<LoginGithub>(_onLoginGithub);

  }
  final UserService _userService;
  final FirebaseAuth _firebaseAuth ;

  void _onEmailChanged(EmailChanged event, Emitter<LoginState> emit) {
    // Update the state with the new email

    final Email emailV = Email.pure();
    final validatorMessage = emailV.validator(event.email);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Email changed: ${event.email}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(
        email: event.email, emailValidationMessage: validatorMessageTitle));
  } 
  void _onEmailUnfocused(EmailUnfocused event, Emitter<LoginState> emit) {
   final previousState = state;
    final emailV = Email.pure();
    final validatorMessage = emailV.validator(previousState.email);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Email unfocused: ${previousState.email}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      email: previousState.email,
      emailValidationMessage: validatorMessageTitle,
    )); 
  }
  void _onPasswordChanged(PasswordChanged event, Emitter<LoginState> emit) {
    // Update the state with the new password
    final Password passwordV = Password.pure();
    final validatorMessage = passwordV.validator(event.password);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Password changed: ${event.password}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(password: event.password, passwordValidationMessage: validatorMessageTitle));
  }

  void _onPasswordUnfocused(PasswordUnfocused event, Emitter<LoginState> emit) {
    // Handle password unfocused logic if needed
    final previousState = state;
    final Password passwordV = Password.pure();
    final validatorMessage = passwordV.validator(previousState.password);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Password unfocused: ${previousState.password}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      password: previousState.password,
      passwordValidationMessage: validatorMessageTitle,
    ));
  }
  void _onPasswordVisibilityToggled(PasswordVisibilityToggled event, Emitter<LoginState> emit) {
    emit(state.copyWith(showPassword: !state.showPassword));
  }
  void _onReset(Reset event, Emitter<LoginState> emit) {
    emit(LoginState.initial());
  }
  Future<void> _onLogin(Login event, Emitter<LoginState> emit) async {
    // Handle login logic here
    // check if email and password are valid
    final emailV = Email.pure();
    final passwordV = Password.pure();
    final emailValidationMessage = emailV.validator(state.email)?.title ?? '';
    final passwordValidationMessage = passwordV.validator(state.password)?.title ?? '';
    if (emailValidationMessage.isNotEmpty || passwordValidationMessage.isNotEmpty) {
      // emit(state.copyWith(
      //   submissionStatus: LogInSubmissionStatus.invalidCredentials,
      //   emailValidationMessage: emailValidationMessage,
      //   passwordValidationMessage: passwordValidationMessage,
      // ));
      return;
    }
    emit(state.copyWith(submissionStatus: LogInSubmissionStatus.inProgress));
    final credential = await signInWithEmailAndPassword();
    if (credential != null) {
      // Handle null credential if needed

      final fullname = credential.user?.displayName ?? state.email.split('@').first;
      final user = await _login(
        identity: state.email,
        loginMethod: LoginMethod.email,
        fullname: fullname,
      );
      if(user== null) {
        emit(state.copyWith(
          submissionStatus: LogInSubmissionStatus.error,
          emailValidationMessage: 'User login failed',
          passwordValidationMessage: '',
        ));
        return;
      }
      
    }
    emit(state.copyWith(
      submissionStatus: LogInSubmissionStatus.success,
      emailValidationMessage: '',
      passwordValidationMessage: '',
    ));

  }
  void _onLoginGoogle(LoginGoogle event, Emitter<LoginState> emit) async {
    emit(state.copyWith(submissionStatus: LogInSubmissionStatus.googleAuthInProgress));
   
  }
  void _onLoginApple(LoginApple event, Emitter<LoginState> emit) async {
    emit(state.copyWith(submissionStatus: LogInSubmissionStatus.githubAuthInProgress));
    
  }
  void _onLoginGithub(LoginGithub event, Emitter<LoginState> emit) async {
    emit(state.copyWith(submissionStatus: LogInSubmissionStatus.githubAuthInProgress));
    
  }

   Future<UserCredential?> signInWithEmailAndPassword() async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: state.email,
          password: state.password);
      return credential;
    } on FirebaseAuthException catch (e) {
      // Handle Firebase authentication errors
      _errorFormatter(e, StackTrace.current);
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Formats error, that occurred during login process.
  void _errorFormatter(Object e, StackTrace stackTrace) {
    addError(e, stackTrace);
    final status = switch (e) {
      LogInWithPasswordFailure(:final FirebaseAuthException error) => switch (
            error.code) {
         'invalid-email'  => LogInSubmissionStatus.invalidCredentials,
          'wrong-password' => LogInSubmissionStatus.invalidCredentials,
          'user-not-found' => LogInSubmissionStatus.userNotFound,
          'INVALID_LOGIN_CREDENTIALS' => LogInSubmissionStatus.invalidCredentials,
          'invalid-credential' => LogInSubmissionStatus.invalidCredentials,
          'NETWORK_ERROR' => LogInSubmissionStatus.networkError,
          'TOO_MANY_REQUESTS' => LogInSubmissionStatus.networkError,
          'USER_DISABLED' => LogInSubmissionStatus.networkError,

          _ => LogInSubmissionStatus.error,
        },
      LogInWithGoogleFailure => LogInSubmissionStatus.googleLogInFailure,
    
      _ => LogInSubmissionStatus.idle,
    };

    final newState = state.copyWith(
      submissionStatus: status,
      //message: e.toString(),
    );
   if (!isClosed) emit(newState);
  }

   Future<tiktokuser.User?> _login(
      {required String identity,
      required LoginMethod loginMethod,
      String? fullname}) async {

      String? deviceToken = "";
    final user = await _userService.logInUser(
        identity: identity,
        loginMethod: loginMethod,
        deviceToken: deviceToken,
        fullName: fullname);
    if (user != null) {
      logI('User login with identity: $user using method:');
      return user;
    }

    return null;
  }
}
