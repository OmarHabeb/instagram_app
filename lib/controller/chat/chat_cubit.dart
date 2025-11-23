import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_app/core/network/global/dio.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/core/repository/chat.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:instagram_app/model/home/chat_model.dart';


import 'package:meta/meta.dart';

part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatRepository chatRepository;
  ChatCubit(this.chatRepository) : super(ChatInitial());
  static ChatCubit get(context) => BlocProvider.of(context);
  userId() {
    return CacheHelper.getData(key: "uId");
  }

  List listMessageModel = [];
  List<UserModel> allUsers = [];

  Future sendMessage(
      {required String userId,
      required String message,
      required String fcmToken}) async {
    emit(sendMessageLoading());
    await chatRepository
        .sendMessage(userId: userId, message: message)
        .then((onValue) async {
      await DioHelper.postData(fcmToken, "Message", message);
      getMessages(docUser: userId);
    });
    emit(sendMessageSuccess());
  }

  getMessages({required String docUser}) {
    emit(GetMessageLoading());
    Stream<QuerySnapshot<Map<String, dynamic>>> data =
        chatRepository.getMessage(userId: docUser);
    data.listen((value) {
      listMessageModel =
          value.docs.map((e) => MessageModel.fromJson(e.data())).toList();
    });
    emit(GetMessageSuccess());
    log(listMessageModel.toString());
  }

  getAllUserData() async {
    emit(GetAllUsersLoadingState());
    QuerySnapshot data = await chatRepository.getAllUsers();
    allUsers = data.docs.map((doc) {
      return UserModel.formJson(doc.data() as Map<String, dynamic>);
    }).toList();
    emit(GetAllUsersSuccessState());
  }
}
