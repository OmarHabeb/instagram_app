import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/model/home/chat_model.dart';

class ChatWebService {
  getAllUsers() async {
    return await FirebaseFirestore.instance.collection('User').get();
  }

  sendMessages({required String docUser, required String message})  {
    MessageModel messageModel = MessageModel(
        message: message,
        dateTime: DateTime.now().toString(),
        senderId: CacheHelper.getData(key: "uId"),
        reciverId: docUser);
     FirebaseFirestore.instance
        .collection("User")
        .doc(CacheHelper.getData(key: "uId"))
        .collection("chats")
        .doc(docUser)
        .collection("messages")
        .doc()
        .set(messageModel.toJson());

     FirebaseFirestore.instance
        .collection("User")
        .doc(docUser)
        .collection("chats")
        .doc(CacheHelper.getData(key: "uId"))
        .collection("messages")
        .doc()
        .set(messageModel.toJson());
  }

  getMessages({required String userId}) {
    return  FirebaseFirestore.instance
        .collection("User")
        .doc(CacheHelper.getData(key: "uId"))
        .collection("chats")
        .doc(userId)
        .collection("messages")
        .orderBy("dateTime").snapshots();
        
  }
}
