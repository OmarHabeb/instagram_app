import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/core/style/widgets/story_icon.dart';
import 'package:instagram_app/view/home/home/screen/chat_screen.dart';
import 'package:instagram_app/view/home/home/widget/posts_widget.dart';
import 'package:instagram_app/view/home/home/widget/storys_icons.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    HomeCubit.get(context).expiredStorys();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15.r),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 128.w,
                    height: 30.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: ProfileCubit.get(context).isDark
                            ? AssetImage("assets/instagram text logo.png")
                            : AssetImage(
                                "assets/instagram text logo light.png",
                              ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.favorite_border, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {
                          NavigationHelper.goTo(context, ChatScreen());
                        },
                        icon: Icon(Icons.message, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.add_box_outlined, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      return Stack(clipBehavior: Clip.none,
                        children: [
                          StoryIcon(
                          image: ProfileCubit.get(context)
                              .userModel
                              .userProfileImage
                              .toString(),
                          height:70,
                          width:70,
                        ),
                        Positioned( bottom: -2 , right: 0,child: InkWell(
                          child: Container(
                            width: 19,
                            height: 19,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black ,width: 0.5),
                              shape: BoxShape.circle,
                              color: Colors.white
                            ),
                            child: Center(child: Icon(Icons.add , color: Colors.black54,size: 19,)),
                          ),
                        ))
                        ],
                      );
                    },
                  ),
                  StorysIcons(),
                ],
              ),
              Divider(),
              PostsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
