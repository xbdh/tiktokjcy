
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';

import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  
 

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginBloc>(),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatelessWidget {
  const LoginView({super.key});


  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      releaseFocus: true,
      resizeToAvoidBottomInset: true,
      body: AppConstrainedScrollView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xlg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Gap.v(AppSpacing.xxxlg + AppSpacing.xxxlg),
            // const AppLogo(
            //   height: AppSpacing.xxxlg,
            //   fit: BoxFit.fitHeight,
            //   width: double.infinity,
            // ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LoginForm(),
                  const Padding(
                    padding: EdgeInsets.only(
                      bottom: AppSpacing.md,
                      top: AppSpacing.xs,
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: ForgotPasswordButton(),
                    ),
                  ),
                  const Align(child: SignInButton()),
                  Row(
                    children: <Widget>[
                      const Expanded(
                        child: AppDivider(
                          endIndent: AppSpacing.sm,
                          indent: AppSpacing.md,
                          color: AppColors.white,
                          height: 36,
                        ),
                      ),
                      Text(
                        'OR',
                        style: context.titleMedium,
                      ),
                      const Expanded(
                        child: AppDivider(
                          color: AppColors.white,
                          indent: AppSpacing.sm,
                          endIndent: AppSpacing.md,
                          height: 36,
                        ),
                      ),
                    ],
                  ),
                  Align(
                    child: AuthProviderSignInButton(
                      provider: AuthProvider.google,
                      onPressed: () =>
                          context.read<LoginBloc>().add(LoginGoogle()),
                    ),
                  ),
                  Align(
                    child: AuthProviderSignInButton(
                      provider: AuthProvider.github,
                      onPressed: () =>
                          context.read<LoginBloc>().add(LoginGithub()),
                    ),
                  ),
                ],
              ),
            ),
            const SignUpNewAccountButton(),
            // ElevatedButton(
            //   onPressed: () {
            //     openSnackbar(
            //       SnackbarMessage.success(
            //        title: 'Success',
            //       ),
            //     );
            //   },
            //   child: const Text('snackbar'),
            // ),
          ],
        ),
      ),
    );
  }
}
