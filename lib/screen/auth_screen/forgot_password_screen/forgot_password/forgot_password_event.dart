part of 'forgot_password_bloc.dart';

@freezed
abstract class ForgotPasswordEvent with _$ForgotPasswordEvent {

  const factory ForgotPasswordEvent.emailChanged({required String email}) = EmailChanged;
  const factory ForgotPasswordEvent.submitted({VoidCallback? onSuccess}) = Submitted;

  const factory ForgotPasswordEvent.emailUnfocused() = EmailUnfocused;
  const factory ForgotPasswordEvent.reset() = Reset;
  //const factory ForgotPasswordEvent.passwordVisibilityToggled() = ForgotPasswordPasswordVisibilityToggled;
}