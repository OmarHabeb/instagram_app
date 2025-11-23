import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/style/like_widget.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';

class PostsWidget extends StatelessWidget {
  const PostsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        return Column(
          children: List.generate(cubit.allPosts.length, (index) {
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
                              image: cubit.postDetails(index, "image"),
                              height: 36,
                              width: 36),
                          SizedBox(width: 15.w),
                          Text(
                            cubit.postDetails(index, "name"),
                            style: TextStyle(
                                fontSize: 12.sp, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz))
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 390.h,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      image: NetworkImage(cubit.allPosts[index].imageUrl!),
                      fit: BoxFit.cover,
                    )),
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
                            list: cubit.allPosts,
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.messenger_outline_outlined)),
                          Text(
                            cubit.allPosts[index].commentNumber.toString(),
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
                    cubit.allPosts[index].caption.toString(),
                  ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}
