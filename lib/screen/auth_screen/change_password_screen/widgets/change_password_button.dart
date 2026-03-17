
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/change_password/change_password_bloc.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/forgot_password_screen.dart';

class ChangePasswordButton extends StatelessWidget {
  const ChangePasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      backgroundColor: const WidgetStatePropertyAll(AppColors.blue),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
    final isLoading = context
        .select((ChangePasswordBloc bloc) => bloc.state.status.isLoading);
    final child = switch (isLoading) {
      true => AppButton.inProgress(style: style, scale: 0.5),
      _ => AppButton.auth(
          context.l10n.changePassword,
          () => context.read<ChangePasswordBloc>().add(
            ChangePasswordEvent.submitted(
              email: context.read<ForgotPasswordBloc>().state.email,
            ),
          ),
          style: style,
        ),
    };
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: switch (context.screenWidth) {
          > 600 => context.screenWidth * .6,
          _ => context.screenWidth,
        },
      ),
      child: child,
    );
  }
}
