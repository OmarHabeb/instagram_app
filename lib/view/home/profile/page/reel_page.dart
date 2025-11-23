import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/home/profile/page/widget/reel_widget.dart';

import 'package:video_player/video_player.dart';

class ReelPage extends StatefulWidget {
  const ReelPage({super.key});

  @override
  State<ReelPage> createState() => _ReelPageState();
}

class _ReelPageState extends State<ReelPage> {
  @override
  void initState() {
      HomeCubit.get(context)
        .getUserReels(userId: HomeCubit.get(context).userId());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        if (state is GetAllReelsLoadingState) {
          return CircularProgressIndicator();
        }
        if (cubit.userReels.isEmpty) {
          return Center(
            child: Text("No reels add yet".tr()),
          );
        }
        return GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: cubit.userControllers.length,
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
                      ReelWidget(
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
