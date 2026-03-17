import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/app/routes/app_router.dart';
import 'package:tiktokjcy/app/view/app_view.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/manager/session_manager.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/app_cubit.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/auth_cubit.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/is_login_cubit.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_profile_screen.dart';
import 'package:tiktokjcy/selector/locale/bloc/locale_bloc.dart';
import 'package:tiktokjcy/selector/theme/bloc/theme_mode_bloc.dart';



/// Key to access the [AppSnackbarState] from the [BuildContext].
final snackbarKey = GlobalKey<AppSnackbarState>();
/// Key to access the [AppLoadingIndeterminateState] from the
/// [BuildContext].
final loadingIndeterminateKey = GlobalKey<AppLoadingIndeterminateState>();

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LocaleBloc(),
        ),
        BlocProvider(
          create: (context) => ThemeModeBloc(),
        ),
        BlocProvider(
          create: (context) => AuthCubit(),
        ),
        BlocProvider(
          create: (context) => AppCubit(
            sessionManager: getIt<SessionManager>(),
          ),
        ),
        BlocProvider(create: (context) => EditProfileBloc(
          userService: getIt<UserService>(),
        )),
        BlocProvider(
          create: (context) => ProfileBloc(
            userService: getIt<UserService>(),
          ),
        ),
      ],
      child: AppView()
    );
  }
}


/// Snack bar to show messages to the user.
void openSnackbar(
  SnackbarMessage message, {
  bool clearIfQueue = false,
  bool undismissable = false,
}) {
  snackbarKey.currentState
      ?.post(message, clearIfQueue: clearIfQueue, undismissable: undismissable);
}

void toggleLoadingIndeterminate({bool enable = true, bool autoHide = false}) =>
    loadingIndeterminateKey.currentState
        ?.setVisibility(visible: enable, autoHide: autoHide);

/// Closes all snack bars.
void closeSnackbars() => snackbarKey.currentState?.closeAll();

void showCurrentlyUnavailableFeature({bool clearIfQueue = true}) =>
    openSnackbar(
      const SnackbarMessage.error(
        title: 'Feature is not available!',
        description:
            'We are trying our best to implement it as fast as possible.',
        icon: Icons.error_outline,
      ),
      clearIfQueue: clearIfQueue,
    );
