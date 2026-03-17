part of 'change_password_bloc.dart';

@freezed
abstract class ChangePasswordEvent with _$ChangePasswordEvent {
  const factory ChangePasswordEvent.passwordChanged({required String password}) = PasswordChanged;
  const factory ChangePasswordEvent.otpChanged({required String otp}) = OtpChanged;
  const factory ChangePasswordEvent.otpUnfocused() = OtpUnfocused;
  const factory ChangePasswordEvent.passwordUnfocused() = PasswordUnfocused;
  const factory ChangePasswordEvent.passwordVisibilityToggled() = PasswordVisibilityToggled;
  const factory ChangePasswordEvent.submitted({required String email}) = Submitted;
  const factory ChangePasswordEvent.reset() = Reset;
}