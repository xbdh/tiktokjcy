
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/debouncer.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up/sign_up_bloc.dart';

class EmailTextField extends StatefulWidget {
  const EmailTextField({super.key});

  @override
  State<EmailTextField> createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {
  final _debouncer = Debouncer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<SignUpBloc>();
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
    final isLoading = context
        .select((SignUpBloc bloc) => bloc.state.submissionStatus.isLoading);
    final emailError =
        context.select((SignUpBloc bloc) => bloc.state.emailValidationMessage);
    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.email,
      enabled: !isLoading,
      textInputType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      onChanged: (v) => _debouncer.run(
        () => context.read<SignUpBloc>().add(EmailChanged(email: v)),
      ),
      errorText: emailError,
    );
  }
}
