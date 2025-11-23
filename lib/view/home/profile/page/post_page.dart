import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/home/profile/page/widget/post_widget.dart';


class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  State<PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostPage> {
  @override
  void initState() {
    HomeCubit.get(context)
        .getUserPosts(userId: HomeCubit.get(context).userId());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
        if (state is GetAllPostsLoadingState) {
          return CircularProgressIndicator();
        }
        if (cubit.userPosts.isEmpty) {
          return Center(
            child: Text("No posts add yet".tr()),
          );
        }
        return GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: cubit.userPosts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 120 / 140),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () => NavigationHelper.goTo(
                  context,
                  PostWidget(
                    index: index,
                  )),
              child: Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: NetworkImage(
                            cubit.userPosts[index].imageUrl.toString()),
                        fit: BoxFit.cover)),
              ),
            );
          },
        );
      },
    );
  }
}
