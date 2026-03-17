
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/app/app.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login/login_bloc.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login_screen.dart';

/// {@template login_form}
/// Login form that contains email and password fields.
/// {@endtemplate}
class LoginForm extends StatefulWidget {
  /// {@macro login_form}
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  void initState() {
    super.initState();
    context.read<LoginBloc>().add(const Reset());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<LoginBloc>().add(const Reset());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state.submissionStatus.isError) {
          openSnackbar(
            SnackbarMessage.error(
              title: loginSubmissionStatusMessage[state.submissionStatus]!.title,
              description:
                  loginSubmissionStatusMessage[state.submissionStatus]?.description,
            ),
            clearIfQueue: true,
          );
        }
      },
      listenWhen: (p, c) => p.submissionStatus != c.submissionStatus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const EmailTextField(),
          const PasswordTextField(),
        ].spacerBetween(height: AppSpacing.md),
      ),
    );
  }
}
