import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:settings_ui/settings_ui.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';
import 'package:tiktokjcy/selector/selector.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleBloc>().state;
    return AppScaffold(
      appBar: AppBar(
          title: Text(
        context.l10n.settingsGeneralLanguageSelectLableText,
      )),
      body: SettingsList(
        platform: context.isIOS ? DevicePlatform.iOS : DevicePlatform.android,
        sections: [
          SettingsSection(
            tiles: [
              SettingsTile(
                title: Text(
                  "简体中文",
                ),
                leading: CountryFlag.fromCountryCode('CN',
                 shape: Circle(),
                ),
                //description: Text('Mobile, Wi-Fi, hotspot')
                trailing: Radio(
                    value: Locale('zh', 'CN'),
                    groupValue: locale,
                    onChanged: (value) {
                      context.read<LocaleBloc>().add(LocaleChanged(value));
                    }),
              ),
              SettingsTile(
                title: Text(
                  "English",
                ),
                leading: CountryFlag.fromCountryCode('US'
                 ,shape: Circle(),
                ),
                trailing: Radio(
                    value: Locale('en', 'US'),
                    groupValue: locale,
                    onChanged: (value) {
                      context.read<LocaleBloc>().add(LocaleChanged(value));
                    }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
