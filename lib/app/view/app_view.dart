
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tiktokjcy/app/app.dart';
import 'package:tiktokjcy/app/routes/app_router.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/arb/app_localizations.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/app_cubit.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/is_login_cubit.dart';
import 'package:tiktokjcy/selector/locale/bloc/locale_bloc.dart';
import 'package:tiktokjcy/selector/theme/bloc/theme_mode_bloc.dart';


class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    final appCubit = context.read<AppCubit>();
    final routerConfig = AppRouter(appCubit).router;
    return BlocBuilder<LocaleBloc, Locale>(
      
      builder: (context, locale) {
        // WidgetsBinding.instance.addPostFrameCallback(
        //   (_) => LocaleSettings.setLocaleRaw(locale.languageCode),
        // );
        return BlocBuilder<ThemeModeBloc, ThemeMode>(
          builder: (context, themeMode) {
            return AnimatedSwitcher(
              duration: 350.ms,
              child: MediaQuery(
                data:MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.noScaling,
                ),
                child: MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  title: 'tiktokjcy',
                  theme:  AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeMode,
                  locale: locale,
                  localizationsDelegates: AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                  builder: (context, child) {
                    //  WidgetsBinding.instance.addPostFrameCallback(
                    //   (_) => initUtilities(context, locale),
                    // );

                    return Stack(
                      children: [
                        child!,
                        AppSnackbar(key: snackbarKey),
                        //AppLoadingIndeterminate(key: loadingIndeterminateKey),
                      ],
                    );
                  },
                  routerConfig: routerConfig,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
