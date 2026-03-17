import 'package:flutter/material.dart';

class UserProfileAppBar extends StatelessWidget {
  const UserProfileAppBar({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Text('User Profile'),
      floating: true,
      pinned: true,
      snap: false,
      backgroundColor: Theme.of(context).colorScheme.primary,
      elevation: 0,
      // leading: IconButton(
      //   icon: Icon(Icons.arrow_back, color: Colors.black),
      //   onPressed: () => Navigator.of(context).pop(),
      // ),
      // actions: [
      //   IconButton(
      //     icon: Icon(Icons.settings, color: Colors.black),
      //     onPressed: () {
      //       // Navigate to settings
      //     },
      //   ),
      // ],
    );
  }
}