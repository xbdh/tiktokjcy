import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:tiktokjcy/common/app_ui/widgets/app_scaffold.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key, required this.userId}) : super(key: key);
  final String? userId;

  @override
  Widget build(BuildContext context) {
    return ProfileView(userId: userId);
  }
}

class ProfileView extends StatefulWidget {
  ProfileView({Key? key, required this.userId}) : super(key: key);
  final String? userId;

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {

  @override
  void initState() {
    super.initState();
    // You can add any initialization logic here if needed
    context.read<ProfileBloc>().add(ProfileRequested(userId: widget.userId));
  }
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      top: false,
      appBar: AppBar(
        title: Text('Profile'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              // Navigate to settings screen
              // You can use Navigator.pushNamed or any other navigation method
              context.goNamed("setting");
            },
          ),
        ],
      ),
     
      body: DefaultTabController(
        length: 3,
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverOverlapAbsorber(
                  handle:
                      NestedScrollView.sliverOverlapAbsorberHandleFor(context),
                  sliver: MultiSliver(
                    children: [
                      //UserProfileAppBar(),
                      UserProfileHeader(),
                      SliverPersistentHeader(
                        pinned: true,
                        //floating: true,
                        delegate: _SliverAppBarDelegate(
                          Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor,
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.grey.withOpacity(0.3),
                                  width: 1.0,
                                ),
                              ),
                            ),
                            child: TabBar(
                              //tabAlignment: TabAlignment.center,
                              //isScrollable: true,
                              indicatorColor: Colors.white,
                              indicatorWeight: 3,
                              // MAKE TAB 平分 整行，每一部分剧中
                              tabs: [
                                Tab(
                                    child: Container(
                                  width: double.infinity,
                                  child: Center(child: Text('标签1')),
                                )),
                                Tab(
                                    child: Container(
                                  width: double.infinity,
                                  child: Center(child: Text('标签2')),
                                )),
                                Tab(
                                    child: Container(
                                  width: double.infinity,
                                  child: Center(child: Text('标签3')),
                                )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ))
            ];
          },
          body: TabBarView(
            children: [
              CreationView(),
              LikeView(),
              CollectionView(), // Assuming CollectionView is defined similarly to CreationView and LikeView
            ],
          ),
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this.child);

  final Widget child;

  @override
  double get minExtent => 48; // 指定高度，确保与之前的TabBar高度相同

  @override
  double get maxExtent => 48;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return child != oldDelegate.child;
  }
}
