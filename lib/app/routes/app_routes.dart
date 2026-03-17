// enum AppRoutes {
//   auth('/auth'),
//   feed('/feed'),
//   timeline('/timeline'),
//   createMedia('/create-media'),
//   reels('/reels'),
//   user('/user'),
//   userProfile('/user-profile', path: '/users/:user_id'),
//   editProfile('/editProfile'),
//   chat('/chat', path: '/chats/:chat_id'),
//   createStories('/create-stories'),
//   userStatistics('/user-statistics'),
//   editProfileInfo('/edit-profile-info', path: 'edit/:label'),
//   publishPost('/publish-post'),
//   search('/search'),
//   createPost('/create-post'),
//   userPosts('/user-posts'),
//   postEdit('/post-edit', path: '/posts/:post_id/edit'),
//   post('/post', path: '/posts/:id'),
//   stories('/stories', path: '/posts/:user_id'),
//   settings('/settings'),
//   accountsecuritysettings('/accountsecuritysettings'),
//   generalsettings('/generalsettings'),
//   notificatiuonssettings('/notificatiuonssettings'),
//   storagesettings('/storagesettings'),
//   aboutsettings('/aboutsettings'),
//   languagesettings('/languagesettings'),
//   imageEdit('/image-edit', path: '/edits/image'),
//   notePush('/note-push', path: '/edits/note'),
//   videoEdit('/video-edit', path: '/edits/video'),
//   reelPush('/reel-push', path: '/edits/reel'),
//   postPush('/post-push', path: '/edits/post_push'),
//   note('/note', path: '/note/:post_id'),
//   darkmodesettings('/darkmodesettings');

//   const AppRoutes(this.route, {this.path});

//   final String route;
//   final String? path;

//   String get name => route.replaceAll('/', '');
// }

// import "package:example/screens.dart";
// import "package:flutter/material.dart";
// import "package:go_router/go_router.dart";
// import "package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart";

// class GoRouterExample extends StatelessWidget {
//   GoRouterExample({super.key});

//   final _parentKey = GlobalKey<NavigatorState>();
//   final _shellKey = GlobalKey<NavigatorState>();

//   final subRoutes = GoRoute(
//     path: "detail",
//     builder: (context, state) => const MainScreen2(
//       useRouter: true,
//     ),
//     routes: [
//       GoRoute(
//         path: "super-detail",
//         builder: (context, state) => const MainScreen3(),
//       ),
//     ],
//   );

//   late final GoRouter goRouter = GoRouter(
//     /// If you want the app to start on the first tab use this:
//     // initialLocation: "/home",
//     navigatorKey: _parentKey,
//     routes: [
//       GoRoute(
//         path: "/",
//         builder: (context, state) => Material(
//           child: Center(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 ElevatedButton(
//                   onPressed: () => context.go("/home"),
//                   child: const Text("Show Router Example"),
//                 ),
//                 const SizedBox(height: 16),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 32),
//                   child: Text(
//                     "This screen could be something you require the user to do before entering the main app content (like a login form)",
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         routes: [
//           StatefulShellRoute.indexedStack(
//             builder: (context, state, navigationShell) =>
//                 PersistentTabView.router(
//               tabs: [
//                 PersistentRouterTabConfig(
//                   item: ItemConfig(
//                     icon: const Icon(Icons.home),
//                     title: "Home",
//                   ),
//                 ),
//                 PersistentRouterTabConfig(
//                   item: ItemConfig(
//                     icon: const Icon(Icons.message),
//                     title: "Messages",
//                   ),
//                 ),
//                 PersistentRouterTabConfig(
//                   item: ItemConfig(
//                     icon: const Icon(Icons.settings),
//                     title: "Settings",
//                   ),
//                 ),
//               ],
//               navBarBuilder: (navBarConfig) => Style1BottomNavBar(
//                 navBarConfig: navBarConfig,
//               ),
//               navigationShell: navigationShell,
//             ),
//             branches: [
//               // The route branch for the 1st Tab
//               StatefulShellBranch(
//                 navigatorKey: _shellKey,
//                 routes: <RouteBase>[
//                   GoRoute(
//                     path: "home",
//                     builder: (context, state) => const MainScreen(
//                       useRouter: true,
//                     ),
//                     routes: [
//                       /// When you use the navigator Key that of the root navigator, this and all the sub routes will be pushed to the root navigator (-> without the navbar)
//                       GoRoute(
//                         parentNavigatorKey: _parentKey,
//                         path: "detail",
//                         builder: (context, state) => const MainScreen2(
//                           useRouter: true,
//                         ),
//                         routes: [
//                           GoRoute(
//                             path: "super-detail",
//                             builder: (context, state) => const MainScreen3(),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),

//               // The route branch for 2nd Tab
//               StatefulShellBranch(
//                 routes: <RouteBase>[
//                   GoRoute(
//                     path: "messages",
//                     builder: (context, state) => const MainScreen(
//                       useRouter: true,
//                     ),
//                     routes: [subRoutes],
//                   ),
//                 ],
//               ),

//               // The route branch for 3rd Tab
//               StatefulShellBranch(
//                 routes: <RouteBase>[
//                   GoRoute(
//                     path: "settings",
//                     builder: (context, state) => const MainScreen(
//                       useRouter: true,
//                     ),
//                     routes: [subRoutes],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     ],
//   );

//   @override
//   Widget build(BuildContext context) => MaterialApp.router(
//         title: "Persistent Bottom Navigation Bar Demo",
//         routerConfig: goRouter,
//       );
// }