import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/auth/auth_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';
import 'package:instagram_app/view/auth/screen/sign_in_screen.dart';
import 'package:instagram_app/view/home/profile/edit_profile/edit_profile_screen.dart';
import 'package:instagram_app/view/home/profile/page/widget/page_widget.dart';
import 'package:instagram_app/view/home/profile/uploadPost/upload_post_widget.dart';
import 'package:instagram_app/view/home/profile/uploadPost/upload_psot_screen.dart';


class ProfileScreen extends StatelessWidget {
   const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(20.r),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      ProfileCubit cubit = ProfileCubit.get(context);
                      if (state is GetUserDataLoadingState) {
                        return CircularProgressIndicator();
                      }
                      return Text(
                        cubit.userModel.userName.toString(),
                        style: TextStyle(
                            fontSize: 25.sp, fontWeight: FontWeight.bold),
                      );
                    },
                  ),
                  Row(
                    children: [
                      IconButton(
                          onPressed: () {
                            showCustomBottomSheet(
                                context,
                                [
                                  ListTile(
                                      leading: Icon(
                                        Icons.video_camera_back_rounded,
                                      ),
                                      onTap: () {
                                        NavigationHelper.goTo(
                                            context,
                                            UploadScreen(
                                              type: 'post',
                                            ));
                                      },
                                      title: Text('Uploade Post or reel'.tr())),
                                  ListTile(
                                      leading: Icon(
                                        Icons.video_camera_back_rounded,
                                      ),
                                      onTap: () {
                                        NavigationHelper.goTo(
                                            context,
                                            UploadScreen(
                                              type: 'story',
                                            ));
                                      },
                                      title: Text('Uploade Story'.tr())),
                                ],
                                "Create".tr());
                          },
                          icon: Icon(Icons.my_library_add_sharp)),
                      IconButton(
                          onPressed: () {
                            showCustomBottomSheet(
                                context,
                                [
                                  ListTile(
                                      leading: Icon(
                                        Icons.sunny,
                                      ),
                                      onTap: () {
                                        ProfileCubit.get(context).changeTheme();
                                        Navigator.pop(context);
                                      },
                                      title: Text('Change Theme'.tr())),
                                  ListTile(
                                      leading: Icon(
                                        Icons.language,
                                      ),
                                      onTap: () {
                                        EasyLocalization.of(context)!
                                                    .currentLocale ==
                                                Locale("en")
                                            ? EasyLocalization.of(context)!
                                                .setLocale(Locale("ar"))
                                            : EasyLocalization.of(context)!
                                                .setLocale(Locale("en"));
                                        Navigator.pop(context);
                                      },
                                      title: Text('Change lang'.tr())),
                                  ListTile(
                                      leading: Icon(
                                        Icons.output,
                                      ),
                                      onTap: () => AuthCubit.get(context)
                                              .logOut()
                                              .then((onValue) {
                                            NavigationHelper.goOffAll(
                                                context, SignInScreen());
                                          }),
                                      title: Text(
                                        'Logout'.tr(),
                                        style: TextStyle(color: Colors.red),
                                      )),
                                ],
                                "Setting".tr());
                          },
                          icon: Icon(Icons.menu))
                    ],
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return StoryIcon(
                        image: ProfileCubit.get(context)
                            .userModel
                            .userProfileImage
                            .toString(),
                        height: 90,
                        width: 90,
                      );
                    },
                  ),
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      ProfileCubit cubit = ProfileCubit.get(context);
                      return Row(
                        children: [
                          Column(
                            children: [
                              Text(cubit.userModel.posts.toString()),
                              Text("Posts".tr()),
                            ],
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          Column(
                            children: [
                              Text(cubit.userModel.followers.toString()),
                              Text("Followers".tr()),
                            ],
                          ),
                          SizedBox(
                            width: 20.w,
                          ),
                          Column(
                            children: [
                              Text(cubit.userModel.following.toString()),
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
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is GetUserDataLoadingState) {
                    return CircularProgressIndicator();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ProfileCubit.get(context).userModel.name.toString(),
                        style: TextStyle(
                            fontSize: 20.sp, fontWeight: FontWeight.bold),
                      ),
                      ProfileCubit.get(context).userModel.bio == null
                          ? Text("")
                          : Text(
                              ProfileCubit.get(context)
                                  .userModel
                                  .bio
                                  .toString(),
                              style: TextStyle(
                                  fontSize: 20.sp, fontWeight: FontWeight.bold),
                            ),
                    ],
                  );
                },
              ),
              Row(
                children: [
                  Expanded(
                      child: Container(
                    height: 30.h,
                    color: const Color.fromARGB(115, 51, 51, 51),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          NavigationHelper.goTo(context, EditProfileScreen());
                        },
                        child: Text(
                          'Edit Profile'.tr(),
                        ),
                      ),
                    ),
                  )),
                  SizedBox(
                    width: 10.w,
                  ),
                  Container(
                      height: 30.h,
                      color: const Color.fromARGB(115, 51, 51, 51),
                      child: Icon(Icons.arrow_drop_down))
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              PageWidget()
            ],
          ),
        ),
      ),
    );
  }
}
