
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/forgot_password_screen.dart';


class ForgotPasswordEmailField extends StatefulWidget {
  const ForgotPasswordEmailField({super.key});

  @override
  State<ForgotPasswordEmailField> createState() =>
      _ForgotPasswordEmailFieldState();
}

class _ForgotPasswordEmailFieldState extends State<ForgotPasswordEmailField> {
  late Debouncer _debouncer;
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _debouncer = Debouncer();
    final bloc = context.read<ForgotPasswordBloc>();
    bloc.add(Reset());
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        bloc.add(EmailUnfocused());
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
    final emailError = context.select(
      (ForgotPasswordBloc cubit) => cubit.state.emailValidationMessage
    );
    final isLoading = context.select(
      (ForgotPasswordBloc cubit) => cubit.state.submissionStatus.isLoading
    );

    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.email,
      enabled: !isLoading,
      textInputAction: TextInputAction.next,
      textInputType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      onChanged: (v) => _debouncer.run(
        () => context.read<ForgotPasswordBloc>().add(
        EmailChanged(email: v),
        ),
      ),
      errorText: emailError,
    );
  }
}
