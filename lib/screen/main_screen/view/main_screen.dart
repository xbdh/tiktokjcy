// ignore_for_file: avoid_positional_boolean_parameters

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/screen/main_screen/main_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return MainView(navigationShell: navigationShell);
  }
}

/// {@template home_view}
/// Main view of the application. It contains the [navigationShell] that will
/// handle the navigation between the different bottom navigation bars.
/// {@endtemplate}
class MainView extends StatefulWidget {
  /// {@macro home_view}
  const MainView({required this.navigationShell, Key? key}) : super(key: key);

  /// Navigation shell that will handle the navigation between the different
  /// bottom navigation bars.
  final StatefulNavigationShell navigationShell;

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
 
  @override
  void initState() {
    super.initState();
    //_videoPlayerState = VideoPlayerState();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: widget.navigationShell,
      bottomNavigationBar:
          BottomNavBar(navigationShell: widget.navigationShell),
    );
  }
}

        
      

