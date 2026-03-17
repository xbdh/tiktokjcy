
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/change_password_screen.dart';


class ChangePasswordField extends StatefulWidget {
  const ChangePasswordField({super.key});

  @override
  State<ChangePasswordField> createState() => _ChangePasswordFieldState();
}

class _ChangePasswordFieldState extends State<ChangePasswordField> {
  late Debouncer _debouncer;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _debouncer = Debouncer();
    final bloc = context.read<ChangePasswordBloc>();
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
      (ChangePasswordBloc cubit) => cubit.state.passwordValidationMessage,
    );
    final showPassword = context.select(
      (ChangePasswordBloc cubit) => cubit.state.showPassword,
    );
    final isLoading = context.select(
      (ChangePasswordBloc cubit) => cubit.state.status.isLoading,
    );

    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.newPasswordText,
      enabled: !isLoading,
      obscureText: !showPassword,
      textInputAction: TextInputAction.done,
      textInputType: TextInputType.visiblePassword,
      autofillHints: const [AutofillHints.password],
      onChanged: (v) => _debouncer.run(
        () => context.read<ChangePasswordBloc>()
      ),
      errorText: passwordError,
      suffixIcon: Tappable.faded(
        backgroundColor: AppColors.transparent,
        onTap: () => context.read<ChangePasswordBloc>().add(const PasswordVisibilityToggled()),
        child: Icon(
          !showPassword ? Icons.visibility : Icons.visibility_off,
          color: context.customAdaptiveColor(light: AppColors.grey),
        ),
      ),
    );
  }
}
