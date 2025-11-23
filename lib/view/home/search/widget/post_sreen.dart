import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/style/like_widget.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';
import 'package:instagram_app/model/home/post_model.dart';


class PostSreen extends StatelessWidget {
  final int? index;
  List<PostModel> userPosts;
  int userIndex;
   ScrollController _pageController = ScrollController();

  PostSreen({super.key, this.index, required this.userPosts, required this.userIndex})
      : _pageController = ScrollController(initialScrollOffset: index! * 500);

  @override
  Widget build(BuildContext context) {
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
                            image: HomeCubit.get(context)
                                .allUsers[userIndex]
                                .userProfileImage,
                            height: 36,
                            width: 36),
                        SizedBox(width: 15.w),
                        Text(
                          HomeCubit.get(context)
                              .allUsers[userIndex]
                              .name
                              .toString(),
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
                    userPosts[index].imageUrl!,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        LikeWidget(
                          index: index,
                          type: "post",
                          list: HomeCubit.get(context).userPosts,
                        ),
                        IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.messenger_outline_outlined)),
                        Text(
                          userPosts[index].commentNumber.toString(),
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
                  userPosts[index].caption.toString(),
                ),
              ],
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider();
        },
        itemCount: userPosts.length,
      ),
    ));
  }
}
