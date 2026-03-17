import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/model/user_model/user.dart' as tiktokuser;
import 'package:tiktokjcy/screen/auth_screen/auth_exception.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/email.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/fullname.dart';
import 'package:tiktokjcy/screen/auth_screen/form_fields/password.dart';
import 'package:tiktokjcy/screen/auth_screen/submission_status_message.dart';

part 'sign_up_state.dart';
part 'sign_up_event.dart';
part 'sign_up_bloc.freezed.dart';
//part 'sign_up_bloc.g.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc({
    required UserService userService,
    required FirebaseAuth firebaseAuth,
  })  : _userService = userService,
        _firebaseAuth = firebaseAuth,
        super(SignUpState.initial()) {
    on<EmailChanged>(_onEmailChanged);
    on<EmailUnfocused>(_onEmailUnfocused);
    on<PasswordChanged>(_onPasswordChanged);
    on<PasswordUnfocused>(_onPasswordUnfocused);
    on<FullnameChanged>(_onFullnameChanged);
    on<FullnameUnfocused>(_onFullnameUnfocused);
    on<UsernameChanged>(_onUsernameChanged);
    on<UsernameUnfocused>(_onUsernameUnfocused);
    on<PasswordVisibilityToggled>(_onPasswordVisibilityToggled);

    on<CreateAccount>(_CreateAccount);
 
  }
  final UserService _userService;
  final FirebaseAuth _firebaseAuth;

  void _onEmailChanged(EmailChanged event, Emitter<SignUpState> emit) {
    final Email emailV = Email.pure();
    final validatorMessage = emailV.validator(event.email);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Email changed: ${event.email}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(
        email: event.email, emailValidationMessage: validatorMessageTitle));
  }

  void _onEmailUnfocused(EmailUnfocused event, Emitter<SignUpState> emit) {
    final previousState = state;
    final emailV = Email.pure();
    final validatorMessage = emailV.validator(previousState.email);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Email unfocused: ${previousState.email}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      email: previousState.email,
      emailValidationMessage: validatorMessageTitle,
    ));

    // Handle email unfocused logic if needed
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<SignUpState> emit) {
    final Password passwordV = Password.pure();
    final validatorMessage = passwordV.validator(event.password);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Password changed: ${event.password}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(
        password: event.password,
        passwordValidationMessage: validatorMessageTitle));
  }

  void _onPasswordUnfocused(
      PasswordUnfocused event, Emitter<SignUpState> emit) {
    // Handle password unfocused logic if needed
    final previousState = state;
    final passwordV = Password.pure();
    final validatorMessage = passwordV.validator(previousState.password);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Password unfocused: ${previousState.password}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      password: previousState.password,
      passwordValidationMessage: validatorMessageTitle,
    ));
  }

  void _onFullnameChanged(FullnameChanged event, Emitter<SignUpState> emit) {
    final Fullname fullnameV = Fullname.pure();
    final validatorMessage = fullnameV.validator(event.fullname);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Fullname changed: ${event.fullname}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(
        fullname: event.fullname,
        fullnameValidationMessage: validatorMessageTitle));
  }

  void _onFullnameUnfocused(
    FullnameUnfocused event, Emitter<SignUpState> emit) {
    // Handle fullname unfocused logic if needed

    final previousState = state;
    final fullnameV = Fullname.pure();
    final validatorMessage = fullnameV.validator(previousState.fullname);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Fullname unfocused: ${previousState.fullname}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      fullname: previousState.fullname,
      fullnameValidationMessage: validatorMessageTitle,
    ));
  }

  void _onUsernameChanged(UsernameChanged event, Emitter<SignUpState> emit) {
    final Fullname fullnameV = Fullname.pure();
    final validatorMessage = fullnameV.validator(event.username);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Username changed: ${event.username}, Validation message: $validatorMessageTitle');
    emit(state.copyWith(
        fullname: event.username,
        fullnameValidationMessage: validatorMessageTitle));
  }

  void _onUsernameUnfocused(
      UsernameUnfocused event, Emitter<SignUpState> emit) {
    final previousState = state;
    final fullnameV = Fullname.pure();
    final validatorMessage = fullnameV.validator(previousState.fullname);
    final validatorMessageTitle = validatorMessage?.title ?? '';
    //logI('Username unfocused: ${previousState.fullname}, Validation message: $validatorMessageTitle');
    emit(previousState.copyWith(
      fullname: previousState.fullname,
      fullnameValidationMessage: validatorMessageTitle,
    ));

    // Handle username unfocused logic if needed
  }

  void _onPasswordVisibilityToggled(
      PasswordVisibilityToggled event, Emitter<SignUpState> emit) {
    final previousState = state;
    emit(previousState.copyWith(
      showPassword: !previousState.showPassword,
    ));
    // Toggle password visibility logic if needed
  }
  // void _onFormSubmitted(FormSubmitted event, Emitter<SignUpState> emit) {
  //   // Handle form submission logic
  //   // You can access the avatarFile if needed
  //   // if (event.avatarFile != null) {
  //   //   // Handle avatar file
  //   // }
  // }

  

  void _CreateAccount(
      CreateAccount event, Emitter<SignUpState> emit) async {
    // Handle account creation logic

    // chek if the email ,fullname and password are valid
    final fullnameV = Fullname.pure();
    final fullnameValidationMessage = fullnameV.validator(state.fullname);
    final emailV = Email.pure();
    final emailValidationMessage = emailV.validator(state.email);
    final passwordV = Password.pure();
    final passwordValidationMessage = passwordV.validator(state.password);
    if (fullnameValidationMessage != null ||
        emailValidationMessage != null ||
        passwordValidationMessage != null) {
      // emit(state.copyWith(
      //   fullnameValidationMessage: fullnameValidationMessage?.title ?? '',
      //   emailValidationMessage: emailValidationMessage?.title ?? '',
      //   passwordValidationMessage: passwordValidationMessage?.title ?? '',
      // ));
      return;
    }

    emit(state.copyWith(
      submissionStatus: SignUpSubmissionStatus.inProgress,
    ));
    UserCredential? credential = await createUserWithEmailAndPassword();
    if (credential != null) {
      final user=await _signUp(
          identity: state.email,
          loginMethod: LoginMethod.email,
          fullname: state.fullname);

      await credential.user?.updateDisplayName(state.fullname.trim());
      //await credential.user?.sendEmailVerification();
      if (user == null) {
        emit(state.copyWith(
          submissionStatus: SignUpSubmissionStatus.error,
          fullnameValidationMessage: 'User registration failed',
          emailValidationMessage: '',
          passwordValidationMessage: '',
        ));
        return;
      }
    }

    emit(state.copyWith(
      submissionStatus: SignUpSubmissionStatus.success,
    ));
    // final credential = await _firebaseAuth.createUserWithEmailAndPassword(
    //   email: state.email,
    //   password: state.password,
    // );
    logI('Credential: $credential');
  }

 

  Future<tiktokuser.User?> _signUp(
      {required String identity,
      required LoginMethod loginMethod,
      String? fullname}) async {

      String? deviceToken = "";
    final user = await _userService.logInUser(
        identity: identity,
        loginMethod: loginMethod,
        deviceToken: deviceToken,
        fullName: fullname);

        if (user?.newRegister == true) {
          //todo: save user to session
        }
    if (user != null) {
      logI('User registered with identity: $user using method:');
      return user;
    }

    return null;
  }

  Future<UserCredential?> createUserWithEmailAndPassword() async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: state.email,
        password: state.password,
      );
      //SessionManager.instance.setPassword(passwordController.text.trim());
      return credential;
    } on FirebaseAuthException catch (e) {
      _errorFormatter(e, StackTrace.current);
    }
    return null;
  }

  Future<UserCredential?> signInWithEmailAndPassword() async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: "hhh",
        password: 'hhh',
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      _errorFormatter(e, StackTrace.current);
      //return null;
    }
    return null;
  }

  /// Defines method to format error. It is used to format error in order to
  /// show it to user.
  void _errorFormatter(Object e, StackTrace stackTrace) {
    addError(e, stackTrace);

    // SignUpSubmissionStatus submissionStatus() {
    //   return SignUpSubmissionStatus.error;
    // }

    // final newState = state.copyWith(
    //   submissionStatus: submissionStatus(),
    // );
    final status = switch (e) {
      SignUpWithPasswordFailure(:final FirebaseAuthException error) => switch (
            error.code) {
          'email-already-in-use' =>
            SignUpSubmissionStatus.emailAlreadyRegistered,
          'weak-password' => SignUpSubmissionStatus.weakPassword,
          'invalid-email' => SignUpSubmissionStatus.invalidEmail,
          'too-many-requests' => SignUpSubmissionStatus.networkError,
          _ => SignUpSubmissionStatus.error,
        },
      _ => SignUpSubmissionStatus.idle,
    };

    final newState = state.copyWith(
      submissionStatus: status,
      //message: e.toString(),
    );
    if (!isClosed) {
      emit(newState);
    }
  }
}
