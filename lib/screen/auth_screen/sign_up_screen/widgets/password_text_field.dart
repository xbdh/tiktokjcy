
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/debouncer.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up/sign_up_bloc.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({super.key});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  final _debouncer = Debouncer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<SignUpBloc>();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        bloc.add(PasswordUnfocused());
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
    final isLoading = context
        .select((SignUpBloc bloc) => bloc.state.submissionStatus.isLoading);
    final passwordError = context
        .select((SignUpBloc bloc) => bloc.state.passwordValidationMessage);
    final showPassword =
        context.select((SignUpBloc bloc) => bloc.state.showPassword);
    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      textInputAction: TextInputAction.done,
      textInputType: TextInputType.visiblePassword,
      autofillHints: const [AutofillHints.password],
      onFieldSubmitted: (_) => context.read<SignUpBloc>().add(CreateAccount()),
      hintText: context.l10n.password,
      enabled: !isLoading,
      obscureText: !showPassword,
      onChanged: (v) => _debouncer.run(
        () => context.read<SignUpBloc>().add(PasswordChanged(password: v)),
      ),
      errorText: passwordError,
      suffixIcon: Tappable.faded(
        backgroundColor: AppColors.transparent,
        onTap: isLoading
            ? null
            : () => context.read<SignUpBloc>().add(PasswordVisibilityToggled()),
        child: Icon(
          !showPassword ? Icons.visibility : Icons.visibility_off,
          color: context
              .customAdaptiveColor(dark: AppColors.grey)
              .withOpacity(isLoading ? .4 : 1),
        ),
      ),
    );
  }
}
