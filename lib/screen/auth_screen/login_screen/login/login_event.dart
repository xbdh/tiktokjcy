part of 'login_bloc.dart';

@freezed
abstract class LoginEvent with _$LoginEvent {
  //const factory LoginEvent.fullnameChanged(String fullname) = FullnameChanged;
  const factory LoginEvent.emailChanged({required String email}) = EmailChanged;
  const factory LoginEvent.passwordChanged({required String password}) = PasswordChanged;
  const factory LoginEvent.emailUnfocused() = EmailUnfocused;
  const factory LoginEvent.passwordUnfocused() = PasswordUnfocused;


  //const factory LoginEvent.submitted() = Submitted;
  //const factory LoginEvent.fullnameUnfocused() = FullnameUnfocused;

  const factory LoginEvent.passwordVisibilityToggled() = PasswordVisibilityToggled;
  const factory LoginEvent.reset() = Reset;

    // 登录
  const factory LoginEvent.login() = Login;

  // google 登录
  const factory LoginEvent.loginGoogle() = LoginGoogle;

  // apple 登录
  const factory LoginEvent.loginApple() = LoginApple;

  // github 登录
  const factory LoginEvent.loginGithub() = LoginGithub;
}
