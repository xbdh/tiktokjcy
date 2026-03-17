
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login/login_bloc.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({
    super.key,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  final _debouncer = Debouncer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<LoginBloc>();
    bloc.add(const Reset());
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        bloc.add(const PasswordUnfocused());
      }
    });
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final passwordError = context.select(
      (LoginBloc bloc) => bloc.state.passwordValidationMessage,
    );
    final showPassword = context.select(
      (LoginBloc bloc) => bloc.state.showPassword,
    );
    final isLoading = context.select(
      (LoginBloc bloc) => bloc.state.submissionStatus.isLoading,
    );
    return AppTextField(
      key: const ValueKey('loginPasswordTextField'),
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.password,
      enabled: !isLoading,
      obscureText: !showPassword,
      textInputType: TextInputType.visiblePassword,
      autofillHints: const [AutofillHints.password],
      textInputAction: TextInputAction.done,
      //onFieldSubmitted: (_) => context.read<LoginBloc>().add(const PasswordSubmitted()),
      onChanged: (v) => _debouncer.run(
        () => context.read<LoginBloc>().add(PasswordChanged(password: v.trim())),
      ),
      errorText: passwordError,
      suffixIcon: Tappable.faded(
        backgroundColor: AppColors.transparent,
        onTap: () => context.read<LoginBloc>().add(const PasswordVisibilityToggled()),
        child: Icon(
          !showPassword ? Icons.visibility : Icons.visibility_off,
          color: context.customAdaptiveColor(light: AppColors.grey),
        ),
      ),
    );
  }
}
