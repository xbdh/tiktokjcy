
import 'package:flutter/material.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/forgot_password_screen.dart';


class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tappable.faded(
      throttle: true,
      throttleDuration: 650.ms,
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          ManageForgotPasswordPage.route(),
          (_) => true,
        );
      },
      child: Text(
        context.l10n.forgetPassword,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.titleSmall?.copyWith(color: AppColors.blue),
      ),
    );
  }
}
