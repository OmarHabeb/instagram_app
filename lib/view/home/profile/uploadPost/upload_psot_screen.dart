import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';

import 'package:video_player/video_player.dart';

class UploadScreen extends StatelessWidget {
  String type;
  UploadScreen({super.key, required this.type});
  TextEditingController textController = TextEditingController();
  late VideoPlayerController videoPlayerController;
  @override
  Widget build(BuildContext context) {
    var cubit = HomeCubit.get(context);
    return Scaffold(
        body: SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(20.r),
        width: MediaQuery.of(context).size.width,
        child: Column(children: [
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Cancel".tr(),
                        style: TextStyle(color: Colors.grey, fontSize: 16.sp),
                      )),
                  Text(
                    type == "post" ? "Upload Post".tr() : "Upload Story".tr(),
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      return TextButton(
                          onPressed: () {
                            type == "post"
                                ? cubit
                                    .uploadPost(caption: textController.text)
                                    .then((onValue) async {
                                    await ProfileCubit.get(context)
                                        .getUserData();
                                    cubit.getUserPosts(userId: cubit.userId());
                                    cubit.getUserReels(userId: cubit.userId());
                                    await cubit.getAllPosts();
                                    await cubit.getAllReels();
                                    Navigator.pop(context);
                                  })
                                : cubit.uploadstory().then((onValue) {
                                    cubit.getAllStroys();
                                    Navigator.pop(context);
                                  });
                          },
                          child: Text(
                            "Done".tr(),
                            style:
                                TextStyle(color: Colors.blue, fontSize: 16.sp),
                          ));
                    },
                  ),
                ],
              ),
              BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
                if (state is PickLoadingState) {
                  return SizedBox(
                    width: double.infinity,
                    height: 400,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                } else if (state is PickSuccessState) {
                  return type == "post"
                      ? SizedBox(
                          width: 200,
                          height: 400.h,
                          child: cubit.PostFile!.path.contains("mp4")
                              ? VideoPlayer(videoPlayerController =
                                  VideoPlayerController.file(cubit.PostFile!)
                                    ..initialize().then((onValue) {
                                      videoPlayerController.pause();
                                    }))
                              : Image.file(
                                  cubit.PostFile!,
                                  fit: BoxFit.cover,
                                ),
                        )
                      : SizedBox(
                          width: 200,
                          height: 400.h,
                          child: cubit.storyFile!.path.contains("mp4")
                              ? VideoPlayer(videoPlayerController =
                                  VideoPlayerController.file(cubit.storyFile!)
                                    ..initialize().then((onValue) {
                                      videoPlayerController.pause();
                                    }))
                              : Image.file(
                                  cubit.storyFile!,
                                  fit: BoxFit.cover,
                                ),
                        );
                } else {
                  return type == "post"
                      ? SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 400.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("No post upload".tr()),
                              SizedBox(
                                height: 10.h,
                              ),
                              InkWell(
                                onTap: () => cubit.picker(type: "post"),
                                child: Container(
                                  width: 120.w,
                                  height: 60.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15.r),
                                      color:
                                          Colors.grey.withValues(alpha: 0.1)),
                                  child: Center(child: Text("Add post".tr())),
                                ),
                              ),
                            ],
                          ),
                        )
                      : SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: 400.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("No story upload".tr()),
                              SizedBox(
                                height: 10.h,
                              ),
                              InkWell(
                                onTap: () => cubit.picker(type: "story"),
                                child: Container(
                                  width: 120.w,
                                  height: 60.h,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15.r),
                                      color:
                                          Colors.grey.withValues(alpha: 0.1)),
                                  child: Center(child: Text("Add story".tr())),
                                ),
                              ),
                            ],
                          ),
                        );
                }
              }),
              SizedBox(
                height: 20.h,
              ),
              TextField(
                controller: textController,
                decoration: InputDecoration(
                    label: Text("Caption".tr()),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                      color: Colors.grey,
                    )),
                    border: OutlineInputBorder(
                        borderSide: BorderSide(
                      color: Colors.grey,
                    )),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                      color: Colors.grey,
                    ))),
              ),
            ],
          )
        ]),
      ),
    ));
  }
}
