import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/home/search/widget/reel_screen.dart';
import 'package:video_player/video_player.dart';

class UserReelWiget extends StatefulWidget {
  int userIndex;
  UserReelWiget({super.key, required this.userIndex});

  @override
  State<UserReelWiget> createState() => _UserReelWigetState();
}

class _UserReelWigetState extends State<UserReelWiget> {
  @override
  void initState() {
    HomeCubit.get(context).getUserReels(
        userId:
            HomeCubit.get(context).allUsers[widget.userIndex].id.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        if(cubit.userReels.isEmpty){
          return Center(child: Text("No Reels add yet".tr()),);
        }
        if (state is GetAllPostsLoadingState) {
          return CircularProgressIndicator();
        }
        return GridView.builder(
          shrinkWrap: false,
          physics: NeverScrollableScrollPhysics(),
          itemCount: cubit.userReels.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 120 / 140),
          itemBuilder: (context, index) {
            return InkWell(
                onTap: () {
                  NavigationHelper.goTo(
                      context,
                      Reel(
                        userIndex: widget.userIndex,
                        currentIndex: index,
                      ));
                },
                child: VideoPlayer(cubit.userControllers[index]));
          },
        );
      },
    );
  }
}
