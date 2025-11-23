import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';

class StoryScreen extends StatelessWidget {
  int userIndex;
  StoryScreen({super.key, required this.userIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  HomeCubit.get(
                    context,
                  ).allStorys[userIndex].imageUrl.toString(),
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 40.h,
            left: 20,
            child: Row(
              children: [
                StoryIcon(
                  image: HomeCubit.get(
                    context,
                  ).haveStory[userIndex].userProfileImage,
                  height: 50,
                  width: 50,
                ),
                SizedBox(width: 15.w),
                Text(
                  HomeCubit.get(context).haveStory[userIndex].name.toString(),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20.h,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.favorite_border)),

                Expanded(
                  child: SizedBox(
                    height: 60.h,
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Message".tr(),
                          hintStyle: TextStyle(color: Colors.white38),

                          filled: true,
                          fillColor: Color.fromARGB(255, 27, 27, 27),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.r),
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 27, 27, 27),
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.r),
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 27, 27, 27),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.r),
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 27, 27, 27),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
