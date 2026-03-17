
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:settings_ui/settings_ui.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/selector/selector.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  @override
  Widget build(BuildContext context) {
    final themeMode = context.watch<ThemeModeBloc>().state;

      final setting_light_theme = SettingsThemeData(
    settingsListBackground: Colors.white,
    titleTextColor: Theme.of(context).colorScheme.primary,
    //settingsTileTextColor: Theme.of(context).colorScheme.primary,
    //settingsSectionBackground:AppColors.brightGrey,
    //titleTextColor: Colors.black,
  );
  final setting_dark_theme = SettingsThemeData(
    settingsListBackground: Colors.black,
    titleTextColor: Theme.of(context).colorScheme.primary,
    //settingsSectionBackground: Colors.,
    //titleTextColor: Colors.white,
  );
     return AppScaffold(
      appBar: AppBar(title: Text(
        context.l10n.settingsGeneralThemeText,
      )),
      body: SettingsList(
        platform: context.isIOS ? DevicePlatform.iOS : DevicePlatform.android,
        lightTheme: setting_light_theme,
        darkTheme: setting_dark_theme,
        sections: [
          SettingsSection(
           
            tiles: [
              SettingsTile(
                title: Text(
                   context.l10n.settingsGeneralLightModeLableText,
                ),
                leading: Icon(Icons.wb_sunny_outlined),
                trailing: Radio(value: ThemeMode.light, groupValue: themeMode, onChanged: (value) {
                  context.read<ThemeModeBloc>().add(ThemeModeChanged(value!));
                })

              ),
              SettingsTile(
                title: Text(
                  context.l10n.settingsGeneralDarkModeLableText,
                ),
                  leading: Icon(Icons.nights_stay_outlined),
                 trailing: Radio(value: ThemeMode.dark, groupValue: themeMode, onChanged: (value) {
                   context.read<ThemeModeBloc>().add(ThemeModeChanged(value!));
                 })
              ),
              SettingsTile(
                title: Text(
                  context.l10n.settingsGeneralSystemModeLableText,
                ),
                 leading: Icon(Icons.settings_outlined),
                 trailing: Radio(value: ThemeMode.system, groupValue: themeMode, onChanged: (value) {
                   context.read<ThemeModeBloc>().add(ThemeModeChanged(value!));
                 }),

              ),
            
            ],
          ),
         
          
        ],
      ),
    );
  }
}