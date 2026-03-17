part of 'sign_up_bloc.dart';

@freezed
abstract class SignUpEvent with _$SignUpEvent {
  // 更改邮箱
  const factory SignUpEvent.emailChanged({required String email}) =
      EmailChanged;

  // 邮箱失去焦点
  const factory SignUpEvent.emailUnfocused() = EmailUnfocused;

  // 更改密码
  const factory SignUpEvent.passwordChanged({required String password}) =
      PasswordChanged;

  // 密码失去焦点
  const factory SignUpEvent.passwordUnfocused() = PasswordUnfocused;

  // 更改全名
  const factory SignUpEvent.fullnameChanged({required String fullname}) =
      FullnameChanged;

  // 全名失去焦点
  const factory SignUpEvent.fullnameUnfocused() = FullnameUnfocused;

  // 更改用户名
  const factory SignUpEvent.usernameChanged({required String username}) =
      UsernameChanged;

  // 用户名失去焦点
  const factory SignUpEvent.usernameUnfocused() = UsernameUnfocused;

  // 切换密码可见性
  const factory SignUpEvent.passwordVisibilityToggled() =
      PasswordVisibilityToggled;

  // 提交表单
  //const factory SignUpEvent.formSubmitted({File? avatarFile}) = FormSubmitted;

  // 重置状态
  const factory SignUpEvent.reset() = Reset;

  // create Account
  const factory SignUpEvent.createAccount() = CreateAccount;


}
//  const factory SignUpEvent.OnCreateAccount() = OnCreateAccount;
// 不可以两个名字相同