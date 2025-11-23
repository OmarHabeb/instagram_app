import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/chat/chat_cubit.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';


class MessagesScreen extends StatelessWidget {
  int index;

  MessagesScreen({super.key, required this.index});

  TextEditingController controller = TextEditingController();
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        ChatCubit.get(context).listMessageModel.clear();
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  SchedulerBinding.instance.addPostFrameCallback((_) {
                    scrollController
                        .jumpTo(scrollController.position.maxScrollExtent);
                  });
                  return ListView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.only(top: 15),
                      itemBuilder: (context, index) {
                        return Align(
                          alignment: ChatCubit.get(context)
                                      .listMessageModel[index]
                                      .senderId ==
                                  ChatCubit.get(context).userId()
                              ? AlignmentDirectional.centerEnd
                              : AlignmentDirectional.centerStart,
                          child: Container(
                            padding: EdgeInsets.all(14),
                            margin: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10),
                                ),
                                color: ChatCubit.get(context)
                                            .listMessageModel[index]
                                            .senderId ==
                                        ChatCubit.get(context).userId()
                                    ? Colors.blue
                                    : Colors.grey),
                            child: Text(
                              ChatCubit.get(context)
                                      .listMessageModel[index]
                                      .message ??
                                  "",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        );
                      },
                      itemCount:
                          ChatCubit.get(context).listMessageModel.length);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                    hintText: "Message".tr(),
                    hintStyle: TextStyle(color: Colors.white38),
                    suffixIcon: IconButton(
                        onPressed: () {
                          ChatCubit.get(context)
                              .sendMessage(
                                  fcmToken: HomeCubit.get(context)
                                      .allUsers[index]
                                      .fcmToken
                                      .toString(),
                                  message: controller.text,
                                  userId: ChatCubit.get(context)
                                      .allUsers[index]
                                      .id
                                      .toString())
                              .then((onValue) {
                            controller.clear();
                          });
                        },
                        icon: const Icon(
                          Icons.send,
                          color: Colors.blue,
                        )),
                    filled: true,
                    fillColor: Color.fromARGB(255, 27, 27, 27),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.r),
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 27, 27, 27),
                        )),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.r),
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 27, 27, 27),
                        )),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15.r),
                        borderSide: BorderSide(
                          color: Color.fromARGB(255, 27, 27, 27),
                        ))),
              ),
            )
          ],
        ),
      ),
    );
  }
}
