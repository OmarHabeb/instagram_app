import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';
import 'package:instagram_app/view/home/search/widget/users_page_widget.dart';

class UserProfileScreen extends StatelessWidget {
  int index;
  UserProfileScreen({super.key, required this.index});
  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20.r),
          margin: EdgeInsets.only(top: 20.r),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is GetAllUsersLoadingState) {
                    return CircularProgressIndicator();
                  }
                  return Text(
                    cubit.allUsers[index].userName.toString(),
                    style:
                        TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold),
                  );
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StoryIcon(
                    image: cubit.allUsers[index].userProfileImage.toString(),
                    height: 90,
                    width: 90,
                  ),
                  BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      return Row(
                        children: [
                          Column(
                            children: [
                              Text(cubit.allUsers[index].posts.toString()),
                              Text("Posts".tr()),
                            ],
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          Column(
                            children: [
                              Text(cubit.allUsers[index].followers.toString()),
                              Text("Followers".tr()),
                            ],
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          Column(
                            children: [
                              Text(cubit.allUsers[index].following.toString()),
                              Text("Following".tr()),
                            ],
                          )
                        ],
                      );
                    },
                  )
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is GetAllUsersLoadingState) {
                    return CircularProgressIndicator();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cubit.allUsers[index].name.toString(),
                        style: TextStyle(
                            fontSize: 20.sp, fontWeight: FontWeight.bold),
                      ),
                      cubit.allUsers[index].bio == null
                          ? Text("")
                          : Text(
                              cubit.allUsers[index].bio.toString(),
                              style: TextStyle(
                                  fontSize: 20.sp, fontWeight: FontWeight.bold),
                            ),
                    ],
                  );
                },
              ),
              SizedBox(
                height: 15.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap: () {
                            cubit
                                .follow(
                                    currentUserId: cubit.userId(),
                                    wannaToFollowId:
                                        cubit.allUsers[index].id.toString(),
                                    index: index)
                                .then((onValue) {
                              ProfileCubit.get(context).getUserData();
                            });
                          },
                          child: cubit.allUsers[index].whoFollowMe!
                                  .contains(cubit.userId())
                              ? Container(
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  child: Center(
                                    child: Text("Following".tr()),
                                  ),
                                )
                              : Container(
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius:
                                          BorderRadius.circular(10.r)),
                                  child: Center(
                                    child: Text("Follow".tr()),
                                  ),
                                ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    width: 10.w,
                  ),
                  Expanded(
                    child: Container(
                      height: 30.h,
                      color: const Color.fromARGB(115, 51, 51, 51),
                      child: Center(
                        child: Text(
                          'Message'.tr(),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              UsersPageWidget(userIndex: index,)
            ],
          ),
        ),
      ),
    );
  }
}
