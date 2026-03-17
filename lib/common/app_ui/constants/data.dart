// ignore_for_file: public_member_api_docs
import 'package:flutter/material.dart';

/// Navigation bar items
List<NavBarItem> mainNavigationBarItems({
  required String homeLabel,
  required String friendsLabel,
  required String createMediaLabel,
  required String inboxLabel,
  required String profileLabel,
  required Widget userProfileAvatar,
}) {

  //final createMediaChild
  // Use IconData directly for NavBarItem.icon
  return <NavBarItem>[
    NavBarItem(icon: Icons.home_filled, label: homeLabel),
    NavBarItem(icon: Icons.people_alt_rounded, label: friendsLabel),
    // padding to make the icon bigger and in the center
    NavBarItem(icon: Icons.add_box_outlined, label: createMediaLabel),
    NavBarItem(icon: Icons.chat_outlined, label: inboxLabel),
    NavBarItem(child: userProfileAvatar, label: profileLabel),
  ];  
}

class NavBarItem {
  NavBarItem({
    this.icon,
    this.label,
    this.child,
  });

  final String? label;
  final Widget? child;
  final IconData? icon;

  String? get tooltip => label;
}

class GradientColor {
  const GradientColor({required this.hex, this.opacity});

  final String hex;
  final double? opacity;
}

enum PremiumGradient {
  fl0(
    colors: [
      GradientColor(hex: '842CD7'),
      GradientColor(hex: '21F5F1', opacity: .8),
    ],
    stops: [0, 1],
  ),
  telegram(
    colors: [
      GradientColor(hex: '6C93FF'),
      GradientColor(hex: '976FFF'),
      GradientColor(hex: 'DF69D1'),
    ],
    stops: [0, .5, 1],
  );

  const PremiumGradient({
    required this.colors,
    required this.stops,
  });

  final List<GradientColor> colors;
  final List<double> stops;
}

List<String> get commentEmojies =>
    ['🩷', '🙌', '🔥', '👏🏻', '😢', '😍', '😮', '😂'];

// List<ModalOption> createMediaModalOptions({
//   required String reelLabel,
//   required String postLabel,
//   required String storyLabel,
//   required BuildContext context,
//   required  Future<List?> Function(String route, {Object? extra})  goTo,
//   required  void Function(String route, {Object? extra})  goToNext,
//   // required  void Function(List<AssetEntity> pickedAssets, {Object? extra}) goNotePick,
//   // required  void Function(AssetEntity pickedAsset, {Object? extra}) goReelPick,
//   required bool enableStory,
//   ValueSetter<String>? onStoryCreated,
// }) =>
//     <ModalOption>[
//       ModalOption(
//         name: reelLabel,
//         iconData: Icons.video_collection_outlined,
//         onTap: () async {
//            final assertfiles = await PickImage().pickVideo(context);
//           if (assertfiles == null) return;
//           // final  editimage = await goTo(
//           //   "video-edit",
//           //   extra: assertfile,
//           // );
//           // if (editimage == null) return;
//           goToNext(
//             "post-push",
//             extra: assertfiles,
//           );
//         }
        
//       ),
//       ModalOption(
//         name: postLabel,
//         iconData: Icons.outbox_outlined,
//         onTap: () async{
//            final assertfiles = await PickImage().pickNote(context);
//           if (assertfiles == null) return;
//           //  final  editedimageList = await goTo(
//           //   "image-edit",
//           //   extra: assertfile,
//           // );
//           // if (editedimageList == null) return;
//           goToNext(
//             "post-push",
//             extra: assertfiles,
//           );
//         }
//       ),
//       if (enableStory)
//         ModalOption(
//           name: storyLabel,
//           iconData: Icons.cameraswitch_outlined,
//           onTap: () => goTo('create-stories', extra: onStoryCreated),
//         ),
//     ];

// List<ModalOption> followerModalOptions({
//   required String unfollowLabel,
//   required VoidCallback onUnfollowTap,
// }) =>
//     <ModalOption>[ModalOption(name: unfollowLabel, onTap: onUnfollowTap)];
