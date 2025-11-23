
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/chat/chat_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/home/home/widget/messages_screen.dart';


class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  void initState() {
    ChatCubit.get(context).getAllUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = ChatCubit.get(context);
    return Scaffold(body: Padding(
      padding:  EdgeInsets.all(15.r),
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          return ListView.separated(
              itemBuilder: (context, index) {
                return cubit.allUsers[index].id != cubit.userId()
                    ? GestureDetector(
                        onTap: () {
                          ChatCubit.get(context).getMessages(
                              docUser: ChatCubit.get(context)
                                  .allUsers[index]
                                  .id
                                  .toString());
      
                          NavigationHelper.goTo(
                              context,
                              MessagesScreen(
                                index: index,
                              ));
                        },
                        child: Row(
                          children: [
                            Container(
                              height: 60.h,
                              width: 60.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: NetworkImage(ChatCubit.get(context)
                                          .allUsers[index]
                                          .userProfileImage
                                          .toString()),
                                      fit: BoxFit.cover)),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(ChatCubit.get(context)
                                .allUsers[index]
                                .userName
                                .toString()),
                          ],
                        ),
                      )
                    : SizedBox();
              },
              separatorBuilder: (context, index) => SizedBox(
                    height: 15.h,
                  ),
              itemCount: cubit.allUsers.length);
        },
      ),
    ));
  }
}
