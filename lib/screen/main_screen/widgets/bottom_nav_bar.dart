


import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/l10n/l10n.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final navigationBarItems = mainNavigationBarItems(
      homeLabel: l10n.homeNavBarItemLabel,
      friendsLabel: l10n.friendsNavBarItemLabel,
      createMediaLabel: l10n.createMediaNavBarItemLabel,
      inboxLabel: l10n.inboxNavBarItemLabel,
      profileLabel: l10n.profileNavBarItemLabel,
      userProfileAvatar: Icon(Icons.account_circle),
    );

    return BottomNavigationBar(
      
      type: BottomNavigationBarType.fixed,
      currentIndex: navigationShell.currentIndex,
      onTap: (index) => {
        if (index == 2)
          {
            
          }
        else
          {
            navigationShell.goBranch(index,
                initialLocation: index == navigationShell.currentIndex),
          }
      },
      iconSize: 28,
      showSelectedLabels: false,
      items: convertNavigationBarItemsToBottomNavigationBarItems(navigationBarItems),
    );
  }
}
// convert navigationBarItems  to BottomNavigationBarItems
List<BottomNavigationBarItem> convertNavigationBarItemsToBottomNavigationBarItems(
    List<NavBarItem> navigationBarItems) {
  final List<BottomNavigationBarItem> bottomNavigationBarItems =
      [];
  for (int index = 0; index < navigationBarItems.length; index++) {
    if (index == 2) {
      bottomNavigationBarItems.add(
        BottomNavigationBarItem(
          icon: 
            Column(
              children: [
                //const SizedBox(height: 20),
                navigationBarItems[index].child ?? Icon(navigationBarItems[index].icon,size: 40,),
               
              ],
            ),
          label: '',
          tooltip: 'Create Media',
        ),
      );
    }else{
 bottomNavigationBarItems.add(
      BottomNavigationBarItem(
        icon: Column(
          children: [
            navigationBarItems[index].child ?? Icon(navigationBarItems[index].icon),
            const SizedBox(height: 2),
            Text(navigationBarItems[index].label ?? ''),
          ],
        ),
        //label: navigationBarItems[index].label ?? '',
        label: '',
        tooltip: navigationBarItems[index].tooltip,
      ),
    );
    } // Skip the create media item
    // Convert NavBarItem to BottomNavigationBarItem
   
  }
  return bottomNavigationBarItems;
}
