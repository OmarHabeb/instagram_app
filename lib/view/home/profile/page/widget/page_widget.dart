import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/view/home/profile/page/post_page.dart';
import 'package:instagram_app/view/home/profile/page/reel_page.dart';
import 'package:instagram_app/view/home/profile/page/tage_page.dart';


class PageWidget extends StatefulWidget {
  const PageWidget({super.key});

  @override
  State<PageWidget> createState() => _PageWidgetState();
}

class _PageWidgetState extends State<PageWidget> {
  final PageController _pageController = PageController();

  final ValueNotifier<int> currentIndex = ValueNotifier<int>(0);

  final List<Map<String, dynamic>> pages = [
    {"Icon": Icons.table_chart, "page": PostPage()},
    {"Icon": Icons.ondemand_video_outlined, "page": ReelPage()},
    {"Icon": Icons.person_pin_rounded, "page": TagePage()},
  ];
  @override
  void initState() {
      //  HomeCubit.get(context)
      //   .getUserPosts(userId: HomeCubit.get(context).userId());
    // HomeCubit.get(context)
    //     .getUserReels(userId: HomeCubit.get(context).userId());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                    icon: Icon(
                      pages[index]["Icon"],
                      color: value == index
                          ? ProfileCubit.get(context).isDark
                              ? Colors.white
                              : Colors.black
                          : Colors.grey,
                    ),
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
