
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login/login_bloc.dart';


class EmailTextField extends StatefulWidget {
  const EmailTextField({
    super.key,
  });

  @override
  State<EmailTextField> createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {
  final _debouncer = Debouncer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<LoginBloc>();
  bloc.add(const Reset());
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        bloc.add(const EmailUnfocused());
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
      (LoginBloc bloc) => bloc.state.emailValidationMessage,
    );
    final isLoading = context.select(
      (LoginBloc bloc) => bloc.state.submissionStatus.isLoading,
    );

    return AppTextField(
      key: const ValueKey('loginEmailTextField'),
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.email,
      enabled: !isLoading,
      textInputAction: TextInputAction.next,
      textInputType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      onChanged: (v) => _debouncer.run(
        () => context.read<LoginBloc>().add(EmailChanged(email: v.trim())),
      ),
      errorText: emailError,
    );
  }
}
