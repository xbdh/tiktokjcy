import 'dart:io';
import 'dart:typed_data';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up/sign_up_bloc.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up_screen.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignUpBloc>(),
      child: const SignUpView(),
    );
  }
}

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  Uint8List? _imageBytes;
  File? _avatarFile;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        title: Text('Test'),
      ),
      resizeToAvoidBottomInset: true,
      body: AppConstrainedScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xlg,
        ),
        child: Column(
          children: [
            const Gap.v(AppSpacing.xxxlg + AppSpacing.xlg),
            //const AppLogo(fit: BoxFit.fitHeight),
            const Text(
              'Logo here',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  const SignUpForm(),
                  Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.xlg,
                ),
                child: Align(
                  child: SignUpButton(
                    avatarFile: _avatarFile,
                  ),
                ),
              ),
                ],
              ),
            ),
            const SignInIntoAccountButton(),
          ],
        ),
      ),
    );
  }
}
