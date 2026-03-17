import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tiktokjcy/common/common.dart';
import 'package:tiktokjcy/screen/auth_screen/auth_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/app_cubit.dart';

import 'package:tiktokjcy/screen/dashboard_screen/dashboard_screen.dart';
import 'package:tiktokjcy/screen/home_screen/view/home_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_item_screen/edit_item_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_item_screen/view/edit_fullname_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/language_screen/language_screen.dart';
import 'package:tiktokjcy/screen/main_screen/main_screen.dart';
import 'package:tiktokjcy/screen/profile_screen/view/profile_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/setting_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/view/setting_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/theme_screen/theme_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

class AppRouter {
  const AppRouter(this.cubit);
  final AppCubit cubit;

  GoRouter get router => GoRouter(
        navigatorKey: _rootNavigatorKey,
        initialLocation: "/profile",
        routes: [
          // Add your routes here

          GoRoute(
            path: '/auth',
            name: 'auth',
            builder: (context, state) {
              return AuthScreen();
            },
          ),
          GoRoute(
              parentNavigatorKey: _rootNavigatorKey,
              path: '/setting',
              name: 'setting',
              builder: (context, state) {
                // final userId = cubit.state.userId;
                return SettingScreen();
              },
              routes: [
                GoRoute(
                    parentNavigatorKey: _rootNavigatorKey,
                    path: '/editProfile',
                    name: 'editProfile',
                    builder: (context, state) {
                      return EditProfileScreen();
                    },
                    routes: [
                      GoRoute(
                        parentNavigatorKey: _rootNavigatorKey,
                        name: 'editFullname',
                        path: '/editFullname',
                        builder: (context, state) {
                          return EditFullnameScreen();
                        },
                      )
                    ]),
                GoRoute(
                  parentNavigatorKey: _rootNavigatorKey,
                  path: '/theme',
                  name: 'theme',
                  builder: (context, state) {
                    return ThemeScreen();
                  },
                ),
                GoRoute(
                  parentNavigatorKey: _rootNavigatorKey,
                  path: '/language',
                  name: 'language',
                  builder: (context, state) {
                    return LanguageScreen();
                  },
                ),
              ]),
          GoRoute(
            path: '/dashboard',
            name: 'dashboard',
            builder: (context, state) {
              return const DashboardScreen();
            },
          ),
          StatefulShellRoute.indexedStack(
              //parentNavigatorKey: _rootNavigatorKey,
              builder: (context, state, navigationShell) {
                return MainScreen(navigationShell: navigationShell);
                // return PersistentTabView.router(
                //     tabs: [
                //       PersistentRouterTabConfig(
                //         item: ItemConfig(
                //           icon: const Icon(Icons.home),
                //           title: "Home",
                //         ),
                //       ),
                //       PersistentRouterTabConfig(
                //         item: ItemConfig(
                //           icon: const Icon(Icons.people_alt_outlined),
                //           title: "Friends",
                //         ),
                //       ),
                //       PersistentRouterTabConfig(
                //         item: ItemConfig(
                //           icon: const Icon(Icons.plus_one_outlined),
                //           //title: "Create Media",
                //         ),
                //       ),
                //        PersistentRouterTabConfig(
                //         item: ItemConfig(
                //           icon: const Icon(Icons.chat_bubble_outline),
                //           title: "Inbox",
                //         ),
                //       ),
                //        PersistentRouterTabConfig(
                //         item: ItemConfig(
                //           icon: const Icon(Icons.account_circle),
                //           title: "Profile",
                //         ),
                //       ),
                //     ],
                //     navBarBuilder: (navBarConfig) => Style15BottomNavBar(
                //       navBarConfig: navBarConfig,
                //     ),
                //     navigationShell: navigationShell,
                //   );
              },
              branches: [
                StatefulShellBranch(
                    //navigatorKey: _shellNavigatorKey,

                    routes: [
                      GoRoute(
                        path: '/home',
                        name: 'home',
                        builder: (context, state) {
                          return HomeScreen();
                        },
                      ),
                    ]),
                StatefulShellBranch(routes: [
                  GoRoute(
                    path: '/friends',
                    name: 'friends',
                    builder: (context, state) {
                      return Scaffold(
                        body: Center(
                          child: Text('Friends'),
                        ),
                      );
                    },
                  ),
                ]),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                        path: '/create-media',
                        //name: AppRoutes.createMedia.name,
                        //parentNavigatorKey: _rootNavigatorKey,
                        redirect: (context, state) => null,
                        routes: []),
                  ],
                ),
                StatefulShellBranch(routes: [
                  GoRoute(
                    path: '/inbox',
                    name: 'inbox',
                    builder: (context, state) {
                      return Scaffold(
                        body: Center(
                          child: Text('Inbox'),
                        ),
                      );
                    },
                  ),
                ]),
                StatefulShellBranch(routes: [
                  GoRoute(
                      path: '/profile',
                      name: 'profile',
                      builder: (context, state) {
                        final userId = cubit.state.userId;
                        return ProfileScreen(userId: userId);
                      },
                      routes: [
                      
                    ]
                  ),
                ]),
              ]),
        ],
        redirect: (context, state) {
          final isLogin = cubit.state.isAuthenticated;
          final isAuthRoute = state.matchedLocation == '/auth';
          final isHomeRoute = state.matchedLocation == '/home';

          logI(
              'GoRouter Redirect: isLogin=$isLogin, isAuthRoute=$isAuthRoute, isHomeRoute=$isHomeRoute');

          if (isHomeRoute && !isLogin) {
            return '/auth';
          }
          if (!isLogin) {
            return '/auth';
          }
          if (isAuthRoute && isLogin) {
            return '/home';
          }

          // 这种写法会导致一直在登录后一直在home
          // if (!isLogin) {
          //   return '/auth';
          // } else {
          //   return '/home';
          // }
        },
        errorBuilder: (context, state) {
          return Scaffold(
            body: Center(
              child: Text('Error: ${state.error}'),
            ),
          );
        },
        refreshListenable: GoRouterRefreshStream(cubit.stream),
      );
}

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream stream) {
    _subscription = stream.listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
