import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tiktokjcy/main_injection.dart';
import 'package:tiktokjcy/screen/auth_screen/auth_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/is_login_cubit.dart';
import 'package:tiktokjcy/screen/dashboard_screen/view/dashboard_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<IsLoginCubit>(),
      child: HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 2,
        length: 3,
        child: Scaffold(
        
          body: Stack(
            children: [
              TabBarView(
                children: [
                  ExploreScreen(),
                  FollowingScreen(),
                  ForYouScreen(),
                  
                ],
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top,
                left: 0,
                right: 0,
                child: Container(
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.black.withOpacity(0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),

                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Icon(Icons.telegram, size: 28),
                      ),
                      Expanded(
                        child: TabBar(
                          tabAlignment: TabAlignment.start,
                          isScrollable: true,
                          indicatorColor: Colors.white,
                          indicatorWeight: 3,
                          indicatorSize: TabBarIndicatorSize.label,
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.white.withOpacity(0.6),
                          labelStyle: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                          labelPadding: EdgeInsets.symmetric(horizontal: 16),
                          tabs: [
                            Tab(text: 'Explore'),
                            Tab(text: 'Following'),
                            Tab(text: 'For You '),

                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Icon(Icons.search, size: 28),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}


class ForYouScreen extends StatelessWidget {
  const ForYouScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemBuilder: (context, index) {
      return ListTile(
        title: Text('For You Item $index'),
      );
    }, itemCount: 20);
  }
}
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60.0),
      child: ListView.builder(itemBuilder: (context, index) {
        return ListTile(
          title: Text('Explore Item $index'),
        );
      }, itemCount: 20),
    );
  }
}
class FollowingScreen extends StatelessWidget {
  const FollowingScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ListView.builder(itemBuilder: (context, index) {
      return ListTile(
        title: Text('Following Item $index'),
      );
    }, itemCount: 20);
  }
}