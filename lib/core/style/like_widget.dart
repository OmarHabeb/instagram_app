import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/model/home/post_model.dart';

class LikeWidget extends StatelessWidget {
  int index;
  String type;
  List<PostModel> list;
  LikeWidget(
      {super.key,  required this.index, required this.type, required this.list});

  @override
  Widget build(BuildContext context) {
    HomeCubit cubit = HomeCubit.get(context);
    return type == "post"
        ? BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return Row(
                children: [
                  IconButton(
                      onPressed: () {
                        cubit.like(
                          postId: list[index].postId.toString(),
                          type: "post",
                          index: index,
                        );
                      },
                      icon: list[index]
                              .whoLike!
                              .contains(HomeCubit.get(context).userId())
                          ? Icon(
                              Icons.favorite,
                              color: Colors.red,
                            )
                          : Icon(Icons.favorite_border)),
                  Text(
                    list[index].likesNumber.toString(),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              );
            },
          )
        : BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return Row(
                children: [
                  IconButton(
                    onPressed: () {
                      cubit.like(
                        postId: list[index].postId.toString(),
                        type: 'reel',
                        index: index,
                      );
                    },
                    icon: list[index].whoLike!.contains(cubit.userId())
                        ? Icon(
                            Icons.favorite,
                            color: Colors.red,
                          )
                        : Icon(Icons.favorite_border),
                  ),
                  Text(
                    list[index].likesNumber.toString(),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              );
            },
          );
  }
}
