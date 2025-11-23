import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';

class PostWidget extends StatelessWidget {
  final int? index;
   ScrollController _pageController = ScrollController();

  PostWidget({super.key, this.index})
      : _pageController = ScrollController(initialScrollOffset: index! * 500);

  @override
  Widget build(BuildContext context) {
    ProfileCubit cubit = ProfileCubit.get(context);
    return Scaffold(
        body: Container(
      padding: EdgeInsets.all(10),
      child: ListView.separated(
        controller: _pageController,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        StoryIcon(
                            image: cubit.userModel.userProfileImage.toString(),
                            height: 36,
                            width: 36),
                        SizedBox(width: 15.w),
                        Text(
                          cubit.userModel.name.toString(),
                          style: TextStyle(
                              fontSize: 12.sp, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))
                  ],
                ),
                SizedBox(height: 10.h),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 390.h,
                  child: Image.network(
                    HomeCubit.get(context).userPosts[index].imageUrl!,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.favorite_border_outlined)),
                        Text(
                          HomeCubit.get(context)
                              .userPosts[index]
                              .likesNumber
                              .toString(),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.messenger_outline_outlined)),
                        Text(
                          HomeCubit.get(context)
                              .userPosts[index]
                              .commentNumber
                              .toString(),
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(onPressed: () {}, icon: Icon(Icons.send)),
                      ],
                    ),
                    Icon(Icons.bookmark_border_outlined)
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  HomeCubit.get(context).userPosts[index].caption.toString(),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider();
        },
        itemCount: HomeCubit.get(context).userPosts.length,
      ),
    ));
  }
}
