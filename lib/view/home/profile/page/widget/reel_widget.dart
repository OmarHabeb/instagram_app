import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';

import 'package:video_player/video_player.dart';

class ReelWidget extends StatelessWidget {
  PageController _pageController = PageController();
  ReelWidget({super.key, currentIndex})
    : _pageController = PageController(initialPage: currentIndex);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        for (var controller in HomeCubit.get(context).userControllers) {
          controller.seekTo(Duration.zero);
          controller.pause();
        }
      },
      child: Scaffold(
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            var cubit = HomeCubit.get(context);
            if (state is PlayVideoLoadingState) {
              return CircularProgressIndicator();
            }
            return PageView.builder(
              scrollDirection: Axis.vertical,
              controller: _pageController,
              itemCount: cubit.userReels.length,
              itemBuilder: (BuildContext context, index) {
                var controller = cubit.userControllers[index];
                var currentIndex = ValueNotifier<double>(0.0);
                cubit.userControllers[index].play();
                cubit.userControllers[index].setLooping(true);
                controller.addListener(() {
                  if (controller.value.isInitialized &&
                      controller.value.isPlaying) {
                    currentIndex.value = controller.value.position.inSeconds
                        .toDouble();
                  }
                });
                return Column(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Stack(
                        children: [
                          Container(child: VideoPlayer(controller)),
                          Positioned(
                            top: 0,
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    cubit.userReels[index].caption.toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 20.h),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 32.w,
                                        height: 32.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              ProfileCubit.get(context)
                                                  .userModel
                                                  .userProfileImage
                                                  .toString(),
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(
                                        ProfileCubit.get(
                                          context,
                                        ).userModel.name.toString(),
                                      ),
                                    ],
                                  ),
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
                                      SizedBox(width: 15.w),
                                      Text("comments"),
                                    ],
                                  ),
                                  SizedBox(height: 20.h),
                                  Row(
                                    children: [
                                      Icon(Icons.favorite_border_outlined),
                                      SizedBox(width: 5.w),
                                      Icon(Icons.messenger_outline_outlined),
                                      SizedBox(width: 5.w),
                                      Icon(Icons.send_outlined),
                                      SizedBox(width: 5.w),
                                      Icon(Icons.more_horiz),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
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
                                    controller.seekTo(
                                      Duration(seconds: value.toInt()),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
