
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/utilities/debouncer.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up/sign_up_bloc.dart';

class FullNameTextField extends StatefulWidget {
  const FullNameTextField({super.key});

  @override
  State<FullNameTextField> createState() => _FullNameTextFieldState();
}

class _FullNameTextFieldState extends State<FullNameTextField> {
  final _debouncer = Debouncer();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    final bloc = context.read<SignUpBloc>();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        bloc.add(
          FullnameUnfocused()
        );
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
    final fullNameError = context
        .select((SignUpBloc bloc) => bloc.state.fullnameValidationMessage );

    return AppTextField(
      filled: true,
      focusNode: _focusNode,
      hintText: context.l10n.fullName,
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.words,
      autofillHints: const [AutofillHints.givenName],
      enabled: !isLoading,
      onChanged: (v) => _debouncer.run(
        () => context.read<SignUpBloc>().add(
          FullnameChanged(fullname: v),
        ),
      ),
      errorText: fullNameError,
      errorMaxLines: 3,
    );
  }
}
