
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/utilities.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/change_password_screen.dart';

class ChangePasswordOtpField extends StatefulWidget {
  const ChangePasswordOtpField({super.key});

  @override
  State<ChangePasswordOtpField> createState() => _ChangePasswordFieldState();
}

class _ChangePasswordFieldState extends State<ChangePasswordOtpField> {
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
        bloc.add(const OtpUnfocused());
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
    final otpError = context.select(
      (ChangePasswordBloc bloc) => bloc.state.otpValidationMessage,
    );
    final isLoading = context.select(
      (ChangePasswordBloc bloc) => bloc.state.status.isLoading,
    );

    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.otpText,
      enabled: !isLoading,
      textInputAction: TextInputAction.next,
      textInputType: TextInputType.number,
      autofillHints: const [AutofillHints.oneTimeCode],
      onChanged: (v) => _debouncer.run(
        () => context.read<ChangePasswordBloc>().add(OtpChanged(otp: v)),
      ),
      errorText: otpError,
    );
  }
}
