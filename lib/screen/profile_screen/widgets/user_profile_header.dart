import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:readmore/readmore.dart';
import 'package:tiktokjcy/common/app_ui/app_ui.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';

class UserProfileHeader extends StatelessWidget {
  const UserProfileHeader({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final user = context.read<ProfileBloc>().state.user;
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state.status == UserProfileStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.status == UserProfileStatus.userUpdateFailed) {
          return Center(child: Text('Failed to load user profile'));
        }
        return SliverPadding(
          padding: const EdgeInsets.all(16.0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // CircleAvatar(
                //   radius: 40,
                //   backgroundImage: NetworkImage('https://example.com/profile.jpg'),
                // ),
                const SizedBox(height: 8.0),
                Text(
                  state.user?.fullname ?? 'No Name',
                ),
                const SizedBox(height: 4.0),
                Text(
                  state.user?.username ?? 'No Username',
                ),
                const SizedBox(height: 4.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('${user?.followerCount ?? 0} Followers'),
                    const SizedBox(width: 16.0),
                    Text('${user?.followingCount ?? 0} Following'),
                    const SizedBox(width: 16.0),
                    Text('${user?.totalPostLikesCount ?? 0} Likes'),
                  ],
                ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.goNamed("setting");
                      },
                      child: Text('Follow'),
                    ),
                    const SizedBox(width: 8.0),
                    OutlinedButton(
                      onPressed: () {},
                      child: Text('Message'),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                ReadMoreText(
                  'Flutter is Google’s mobile UI open source framework to build high-quality native (super fast) interfaces for iOS and Android apps with the unified codebase.',
                  trimMode: TrimMode.Line,
                  trimLines: 2,
                  colorClickableText: Colors.pink,
                  trimCollapsedText: 'more',
                  trimExpandedText: 'less',
                  moreStyle:
                      TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
