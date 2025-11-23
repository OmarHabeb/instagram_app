import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/view/home/search/widget/page/user_post_widget.dart';
import 'package:instagram_app/view/home/search/widget/page/user_reel_wiget.dart';

class UsersPageWidget extends StatelessWidget {
int userIndex;
  UsersPageWidget({super.key, required this .userIndex});
  final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
 
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
 final List<Map<String, dynamic>> pages = [
    {"Icon": Icons.table_chart, "page": UserPostWidget(userIndex: userIndex,)},
    {"Icon": Icons.ondemand_video_outlined, "page": UserReelWiget(userIndex: userIndex,)},
  ];

    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          ValueListenableBuilder<int>(
            valueListenable: currentIndex,
            builder: (context, value, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(pages.length, (index) {
                  return IconButton(
                    icon: Icon(pages[index]["Icon"],
                        color: value == index?ProfileCubit.get(context).isDark?Colors.white:Colors.black:Colors.grey,
                        )
                        ,
                    onPressed: () {
                      currentIndex.value = index;
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  );
                }),
              );
            },
          ),
          SizedBox(
            height: 40.h,
          ),
          SizedBox(
            height: 400,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (value) {
                currentIndex.value = value;
              },
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return pages[index]["page"];
              },
            ),
          ),
        ],
      ),
    );
  }
}
