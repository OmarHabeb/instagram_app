import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/style/like_widget.dart';
import 'package:video_player/video_player.dart';

class Reel extends StatelessWidget {
  int userIndex;
   PageController _pageController = PageController();
  Reel({super.key, currentIndex, required this.userIndex})
      : _pageController = PageController(initialPage: currentIndex);

  @override
  Widget build(BuildContext context) {
    return PopScope(onPopInvokedWithResult: (didPop, result) {
      for (VideoPlayerController controller
          in HomeCubit.get(context).userControllers) {
        controller.seekTo(Duration.zero);
        controller.pause();
      }
    }, child: Scaffold(body: BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        return PageView.builder(
          scrollDirection: Axis.vertical,
          controller: _pageController,
          itemCount: HomeCubit.get(context).userReels.length,
          itemBuilder: (BuildContext context, index) {
            var controller = cubit.userControllers[index];
            var currentIndex = ValueNotifier<double>(0.0);
            cubit.userControllers[index].play();
            cubit.userControllers[index].setLooping(true);
            controller.addListener(() {
              if (controller.value.isInitialized &&
                  controller.value.isPlaying) {
                currentIndex.value =
                    controller.value.position.inSeconds.toDouble();
              }
            });
            return Column(
              children: [
                Expanded(
                  flex: 6,
                  child: Stack(
                    children: [
                      Container(
                        child: VideoPlayer(
                            HomeCubit.get(context).userControllers[index]),
                      ),
                      Positioned(
                        top: 0,
                        child: Padding(
                          padding: EdgeInsets.all(10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                HomeCubit.get(context)
                                    .userReels[index]
                                    .caption
                                    .toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 32.w,
                                    height: 32.h,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                            image: NetworkImage(
                                                HomeCubit.get(context)
                                                    .allUsers[userIndex]
                                                    .userProfileImage
                                                    .toString()),
                                            fit: BoxFit.cover)),
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Text(HomeCubit.get(context)
                                      .allUsers[userIndex]
                                      .name
                                      .toString())
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                          bottom: 10,
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text("views"),
                                    SizedBox(
                                      width: 15.w,
                                    ),
                                    Text("comments"),
                                  ],
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                Row(
                                  children: [
                                    LikeWidget(
                                      index: index,
                                      type: "reel",
                                      list: HomeCubit.get(context).userReels,
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Icon(Icons.messenger_outline_outlined),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Icon(Icons.send_outlined),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Icon(Icons.more_horiz),
                                  ],
                                )
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        controller.value.isPlaying
                            ? controller.pause()
                            : controller.play();
                      },
                      icon: controller.value.isPlaying
                          ? Icon(Icons.pause)
                          : Icon(Icons.play_arrow),
                    ),
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(),
                        child: ValueListenableBuilder<double>(
                          valueListenable: currentIndex,
                          builder: (context, i, child) {
                            return Slider(
                              value: i,
                              min: 0,
                              max: controller.value.duration.inSeconds
                                  .toDouble(),
                              onChanged: (value) {
                                currentIndex.value = value;
                                controller
                                    .seekTo(Duration(seconds: value.toInt()));
                              },
                            );
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ],
            );
          },
        );
      },
    )));
  }
}
