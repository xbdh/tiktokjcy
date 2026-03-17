import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/screen/auth_screen/submission_status_message.dart';

part 'forgot_password_state.dart';
part 'forgot_password_event.dart';
part 'forgot_password_bloc.freezed.dart';
//part 'forgot_password_bloc.g.dart';

class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent,ForgotPasswordState>{
  ForgotPasswordBloc(
    {
      required UserService userService,
    required FirebaseAuth firebaseAuth,
    }
  ) : _userService = userService,
       _firebaseAuth = firebaseAuth,
  super( ForgotPasswordState.initial()){

    on<EmailChanged>(_onEmailChanged);
    on<EmailUnfocused>(_onEmailUnfocused);
    on<Submitted>(_onSubmitted);
    on<Reset>(_onReset);
    
  }
  final UserService _userService;
  final FirebaseAuth _firebaseAuth;

  void _onEmailChanged(EmailChanged event, Emitter<ForgotPasswordState> emit) {
    // Update the state with the new email
    final newEmail = event.email;
    emit(state.copyWith(email: newEmail));
  }
  void _onEmailUnfocused(EmailUnfocused event, Emitter<ForgotPasswordState> emit) {
    // Handle email unfocused logic if needed
    final previousState = state;
    emit(previousState.copyWith(email: previousState.email));
  }
  void _onSubmitted(Submitted event, Emitter<ForgotPasswordState> emit) {
    // Handle the submission logic here
    // For example, you might want to validate the email and trigger a password reset
   
  }
  void _onReset(Reset event, Emitter<ForgotPasswordState> emit) {
    // Reset the state to initial values
    emit(ForgotPasswordState.initial());
  }
}