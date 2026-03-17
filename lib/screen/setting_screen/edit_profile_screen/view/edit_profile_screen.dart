import 'dart:io';

import 'package:adaptive_action_sheet/adaptive_action_sheet.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:tiktokjcy/common/common.dart';
import 'package:tiktokjcy/common/utilities/logger.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_profile_screen.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return EditProfileView();
  }
}

class EditProfileView extends StatefulWidget {
  const EditProfileView({
    super.key,
  });

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.read<ProfileBloc>().state.user;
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
      appBar: AppBar(
        title: Text('Edit Profile'),
      ),
      body: Column(
        children: [
          GestureDetector(
            onTap: () {
              showAdaptiveActionSheet(
                context: context,
                title: const Text('Title'),
                androidBorderRadius: 30,
                actions: <BottomSheetAction>[
                  BottomSheetAction(
                      title: const Text('Item 1'),
                      onPressed: (context) async {
                        final ImagePicker picker = ImagePicker();
                        // Pick an image.
                        final XFile? image =
                            await picker.pickImage(source: ImageSource.gallery);
                        //convert XFile to File
                        final File? file;
                        if (image != null) {
                          file = File(image.path);
                          logI('Picked image path: ${file.path}');
                          context
                              .read<EditProfileBloc>()
                              .add(ProfileUpdatedRequest(profilePhoto: file));
                          // You can now use the 'file' variable as needed
                        } else {
                          logI('No image selected.');
                        }
                      }),
                  BottomSheetAction(
                      title: const Text('Item 2'), onPressed: (context) {}),
                  BottomSheetAction(
                      title: const Text('Item 3'), onPressed: (context) {}),
                ],
                cancelAction: CancelAction(
                  onPressed: (context) {
                    Navigator.pop(context);
                  },
                    title: const Text(
                        'Cancel')), // onPressed parameter is optional by default will dismiss the ActionSheet
              );
            },
            child: CachedNetworkImage(
              width: 100,
              height: 100,
              fit: BoxFit.cover,
        //imageUrl: "https://tiktokjcys3.s3.us-west-2.amazonaws.com/35.png",
        imageUrl: user?.profilePhoto ?? "",
        placeholder: (context, url) => CircularProgressIndicator(),
        errorWidget: (context, url, error) => Icon(Icons.error),
     ),
            // child: CircleAvatar(
            //   radius: 50,
            //   child: Icon(Icons.person, size: 50),
            //   //backgroundImage: AssetImage('assets/images/placeholder.png'), // Replace with user's profile image
            // ),
          ),
          Expanded(
            child: SettingsList(
                lightTheme: setting_light_theme,
                darkTheme: setting_dark_theme,
                platform: context.isAndroid
                    ? DevicePlatform.android
                    : DevicePlatform.iOS,
                sections: [
                  SettingsSection(
                    title: Text('about you'),
                    tiles: [
                      SettingsTile.navigation(
                        title: Text('Fullame'),
                        trailing: Row(
                          children: [
                            Text(user?.fullname ?? 'Fullname'),
                            Icon(Icons.arrow_forward_ios),
                          ],
                        ),
                        onPressed: (context) {
                          context.pushNamed('editFullname');
                        },
                      ),
                      SettingsTile.navigation(
                        title: Text('Username'),
                        trailing: Row(
                          children: [
                            Text(user?.username ?? 'Username'),
                            Icon(Icons.arrow_forward_ios),
                          ],
                        ),
                        onPressed: (context) {},
                      ),
                      SettingsTile.navigation(
                        title: Text('Bio'),
                        trailing: Icon(Icons.arrow_forward_ios),
                        onPressed: (context) {
                          // Handle change bio
                        },
                      ),
                    ],
                  ),
                ]),
          ),
        ],
      ),
    );
  }
}

enum ProfileEditInfoType { username, fullname, bio }

class ExtraData {
  final String appBarTitle;
  final String? description;
  final String? infoValue;
  final String infoLabel;
  final ProfileEditInfoType infoType;

  ExtraData({
    required this.appBarTitle,
    this.description,
    this.infoValue,
    required this.infoLabel,
    required this.infoType,
  });
}
