import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/home/search/widget/post_sreen.dart';

class UserPostWidget extends StatefulWidget {
  int userIndex;
  UserPostWidget({super.key, required this.userIndex});

  @override
  State<UserPostWidget> createState() => _UserPostWidgetState();
}

class _UserPostWidgetState extends State<UserPostWidget> {
  @override
  void initState() {
    HomeCubit.get(context).getUserPosts(
        userId:
            HomeCubit.get(context).allUsers[widget.userIndex].id.toString());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        HomeCubit cubit = HomeCubit.get(context);
       if(cubit.userPosts.isEmpty){
          return Center(child: Text("No posts add yet".tr()),);
        }

        if (state is GetAllPostsLoadingState) {
          return Center(child: CircularProgressIndicator());
        }
        return GridView.builder(
          shrinkWrap: false,
          physics: NeverScrollableScrollPhysics(),
          itemCount: cubit.userPosts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 120 / 140),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                NavigationHelper.goTo(
                    context,
                    PostSreen(
                      userPosts: cubit.userPosts,
                      index: index,
                      userIndex: widget.userIndex,
                    ));
              },
              child: Container(
                width: 50,
                height: 50,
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
