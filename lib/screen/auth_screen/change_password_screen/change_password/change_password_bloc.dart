import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/screen/auth_screen/submission_status_message.dart';

part 'change_password_state.dart';
part 'change_password_event.dart';
part 'change_password_bloc.freezed.dart';
//part 'change_password_bloc.g.dart';

class ChangePasswordBloc extends Bloc<ChangePasswordEvent,ChangePasswordState>{
  ChangePasswordBloc(
    {
      required UserService userService,
      required FirebaseAuth firebaseAuth,
    }
  ) : _userService = userService,
       _firebaseAuth = firebaseAuth,
  super( ChangePasswordState.initial()){
    on<PasswordChanged>(_onPasswordChanged);
    on<OtpChanged>(_onOtpChanged);
    on<OtpUnfocused>(_onOtpUnfocused);
    on<PasswordUnfocused>(_onPasswordUnfocused);
    on<PasswordVisibilityToggled>(_onPasswordVisibilityToggled);
    on<Submitted>(_onSubmitted);
    on<Reset>(_onReset);

  }
  final UserService _userService;
  final FirebaseAuth _firebaseAuth;

  void _onPasswordChanged(PasswordChanged event, Emitter<ChangePasswordState> emit) {
    final newPassword = event.password;
    emit(state.copyWith(password: newPassword));
  }
  void _onOtpChanged(OtpChanged event, Emitter<ChangePasswordState> emit) {
    final newOtp = event.otp;
    emit(state.copyWith(otp: newOtp));
  }
  void _onOtpUnfocused(OtpUnfocused event, Emitter<ChangePasswordState> emit) {
    // Handle OTP unfocused logic if needed
    final previousState = state;
    emit(previousState.copyWith(otp: previousState.otp)); 


  }  void _onPasswordUnfocused(PasswordUnfocused event, Emitter<ChangePasswordState> emit) {
    // Handle password unfocused logic if needed
    final previousState = state;
    emit(previousState.copyWith(password: previousState.password));
  }
  void _onPasswordVisibilityToggled(PasswordVisibilityToggled event, Emitter<ChangePasswordState> emit) {
    final newShowPassword = !state.showPassword;
    emit(state.copyWith(showPassword: newShowPassword));
  }
  void _onSubmitted(Submitted event, Emitter<ChangePasswordState> emit) {
    // Handle the submission logic here
    // For example, you might want to validate the password and OTP

  }
  void _onReset(Reset event, Emitter<ChangePasswordState> emit) {
    // Reset the state to initial values
    emit(ChangePasswordState.initial());
  }
}

