import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';
import 'package:instagram_app/view/home/home/screen/story_screen.dart';

class StorysIcons extends StatelessWidget {
  const StorysIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        return SizedBox(
          height: 80,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: ScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              if(state is GetAllStorysLoadingState){
                return Center(child: CircularProgressIndicator(),);
              }
              return InkWell(
                onTap: (){
                  NavigationHelper.goTo(context, StoryScreen(userIndex:index ,));
                },
                child: Container(
                  decoration: BoxDecoration(),
                  child: StoryIcon(
                    image: cubit.haveStory[index].userProfileImage,
                    height: 70,
                    width: 70,
                  ),
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(
                width: 10.w,
              );
            },
            itemCount: cubit.haveStory.length,
          ),
        );
      },
    );
  }
}
