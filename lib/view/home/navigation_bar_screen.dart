import 'package:flutter/material.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/view/home/home/screen/home_screen.dart';
import 'package:instagram_app/view/home/profile/profile_screen.dart';
import 'package:instagram_app/view/home/reals/reals_screen.dart';
import 'package:instagram_app/view/home/search/search_screen.dart';
import 'package:instagram_app/view/home/shopping/shopping_screen.dart';

class NavigationBarScreeen extends StatefulWidget {
  const NavigationBarScreeen({super.key});

  @override
  State<NavigationBarScreeen> createState() => _NavigationBarScreeenState();
}

class _NavigationBarScreeenState extends State<NavigationBarScreeen> {
  ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
  List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    RealsScreen(),
    ShoppingScreen(),
    ProfileScreen()
  ];
  @override
  void initState() {
    ProfileCubit.get(context).getUserData();
    HomeCubit.get(context).getAllPosts();
    HomeCubit.get(context).getAllUserData();
    HomeCubit.get(context).getAllReels();
    HomeCubit.get(context).getAllStroys();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ValueListenableBuilder<int>(
        valueListenable: currentIndex,
        builder: (context, index, child) {
          return BottomNavigationBar(
              onTap: (value) {
                currentIndex.value = value;
              },
              type: BottomNavigationBarType.fixed,
              currentIndex: index,
              items: [
                BottomNavigationBarItem(
                    icon: Icon(
                      Icons.home,
                    ),
                    label: ""),
                BottomNavigationBarItem(
                    icon: Icon(Icons.search_rounded), label: ""),
                BottomNavigationBarItem(
                    icon: Icon(Icons.video_collection), label: ""),
                BottomNavigationBarItem(
                    icon: Icon(Icons.card_travel), label: ""),
                BottomNavigationBarItem(
                    icon:
                        // Container(
                        //   width: 24.w,
                        //   height: 34.h,
                        //   decoration: BoxDecoration(
                        //     shape: BoxShape.circle,
                        //     image: DecorationImage(
                        //       image: NetworkImage(ProfileCubit.get(context).userModel
                        //           .userProfileImage.toString()),
                        //       fit: BoxFit.cover,
                        //     ),
                        //   ),
                        // ),
                        Icon(Icons.person),
                    label: "")
              ]);
        },
      ),
      body: ValueListenableBuilder<int>(
        valueListenable: currentIndex,
        builder: (context, index, child) {
          return screens[index];
        },
      ),
    );
  }
}
