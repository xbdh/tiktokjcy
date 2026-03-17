import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:retrofit/call_adapter.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/common/app_ui/extensions/extensions.dart';
import 'package:tiktokjcy/l10n/l10n.dart';

class SettingScreen extends StatelessWidget {
  SettingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SettingView();
  }
}

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
  @override
  Widget build(BuildContext context) {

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
    return Scaffold(
      //top: false,
      appBar: AppBar(
        title: Text('Settings'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            context.goNamed("profile");
          },
        ),
      ),
      body: SettingsList(
        lightTheme: setting_light_theme,
        darkTheme: setting_dark_theme,
        platform: context.isAndroid
            ? DevicePlatform.android
            : DevicePlatform.iOS,
      
            sections: [
          SettingsSection(
            title: Text(context.l10n.personal),
            tiles: [
              SettingsTile.navigation(
                leading: Icon(Icons.edit_outlined),
                title: Text(context.l10n.editProfile),
                //value: Text('English'),
                trailing: Icon(Icons.arrow_forward_ios),
                onPressed: (context) {
                  context.goNamed("editProfile");
                },
              ),
              SettingsTile.navigation(
                leading: Icon(Icons.light_mode_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.themeText),
                onPressed: (context) {
                  context.goNamed("theme");
                },
              ),
              SettingsTile.navigation(
                leading: Icon(Icons.language_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.languages),
                onPressed: (context) {
                  context.goNamed("language");
                },
                
              ),
      
              SettingsTile.navigation(
                leading: Icon(Icons.block),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.blockedUsers),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
              SettingsTile.navigation(
                leading: Icon(Icons.qr_code_2_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.myQrCode),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
            ],
            
          ),
          SettingsSection(
            title: Text(context.l10n.privacy),
            tiles: [
      
              SettingsTile.navigation(
                leading: Icon(Icons.remove_red_eye_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.whoCanSeePosts),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
              SettingsTile.switchTile(
                initialValue: true,
                
                leading: Icon(Icons.remove_red_eye_outlined),
               // trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.showMyFollowings),
                onToggle: (value) => print('switch to $value'),
              ),
              SettingsTile.switchTile(
                initialValue: true,
                leading: Icon(Icons.chat_bubble_outline),
                //trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.showChatBtn),
                onToggle: (value) => print('switch to $value'),
              ),
      
              SettingsTile.navigation(
                leading: Icon(Icons.notifications_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.notifications),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
            ],
              
              
          ),SettingsSection(
            title: Text(context.l10n.general),
            tiles: [
              SettingsTile.navigation(
                leading: Icon(Icons.privacy_tip_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.privacyPolicy),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
              SettingsTile.navigation(
                leading: Icon(Icons.info_outline),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.termsOfUse),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
               SettingsTile.navigation(
                leading: Icon(Icons.info_outline),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.privacyPolicy),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
              SettingsTile.navigation(
                leading: Icon(Icons.logout_outlined),
                trailing: Icon(Icons.arrow_forward_ios),
                title: Text(context.l10n.logOut),
                onPressed: (context) {
                  // Handle theme change
                },
              ),
            ],
          )
          
            ],
      ),
    );
  }
}