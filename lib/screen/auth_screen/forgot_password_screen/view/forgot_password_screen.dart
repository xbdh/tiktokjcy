import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/auth_screen/auth_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/change_password_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/view/change_password_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/forgot_password_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/widgets/widgets.dart';

class ManageForgotPasswordPage extends StatelessWidget {
  const ManageForgotPasswordPage({super.key});

  static Route<void> route() => PageRouteBuilder(
        pageBuilder: (_, __, ___) => const ManageForgotPasswordPage(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      );

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ManagePasswordCubit(),
        ),
        BlocProvider(
          create: (context) => getIt<ForgotPasswordBloc>(),
        ),
        BlocProvider(
          create: (context) => getIt<ChangePasswordBloc>(),
        ),
      ],
      child: const ForgotPasswordScreen(),
    );
  }
}

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final showForgotPassword =
        context.select((ManagePasswordCubit b) => b.state);

    return PageTransitionSwitcher(
      reverse: showForgotPassword,
      transitionBuilder: (
        child,
        animation,
        secondaryAnimation,
      ) {
        return SharedAxisTransition(
          animation: animation,
          secondaryAnimation: secondaryAnimation,
          transitionType: SharedAxisTransitionType.horizontal,
          child: child,
        );
      },
      child: showForgotPassword
          ? const ForgotPasswordView()
          : const ChangePasswordView(),
    );
  }
}

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      releaseFocus: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(context.l10n.recoveryPassword),
        centerTitle: false,
      ),
      body: AppConstrainedScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xlg),
        child: Column(
          children: [
            const Gap.v(AppSpacing.xxxlg * 3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ForgotPasswordEmailConfirmationLabel(),
                  const ForgotPasswordForm(),
                  const Align(child: ForgotButtonSendEmailButton()),
                ].spacerBetween(height: AppSpacing.md),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ForgotPasswordEmailConfirmationLabel extends StatelessWidget {
  const ForgotPasswordEmailConfirmationLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      context.l10n.forgotPasswordEmailConfirmation,
      style: context.headlineSmall,
    );
  }
}
