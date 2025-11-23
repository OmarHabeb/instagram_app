import 'dart:developer';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthWebService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future login({required String email, required password}) async {
    final UserCredential user = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return user.user!.uid;
  }

  Future register({
    required emailOrPhoneNumber,
    required password,
    required String name,
    required File imageFile,
    required String userName,
  }) async {
    final UserCredential? user = await _firebaseAuth
        .createUserWithEmailAndPassword(
          email: emailOrPhoneNumber,
          password: password,
        )
        .then((value) {
          setUserProfilepic(
            imageFile: imageFile,
            userId: value.user!.uid.toString(),
          );
          final String path = "${value.user!.uid}/profile/${value.user!.uid}";
          var image = Supabase.instance.client.storage
              .from('user')
              .getPublicUrl(path);

          log(image);
          setUser(
            id: value.user!.uid,
            name: name,
            email: emailOrPhoneNumber,
            userProfileImage: image,
            userName: userName,
          );
        })
        .catchError((onError) {
         log(onError);
        });

    return user!.user!.uid;
  }

  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }
}

void setUser({
  required String id,
  required String name,
  required String email,
  required String userProfileImage,
  required String userName,
}) async {
  UserModel userModel = UserModel(
    id: id,
    name: name,
    email: email,
    userProfileImage: userProfileImage,
    userName: userName,
    fcmToken: await FirebaseMessaging.instance.getToken(),
  );
  FirebaseFirestore.instance.collection('User').doc(id).set(userModel.toJson());
}

Future setUserProfilepic({
  required File imageFile,
  required String userId,
}) async {
  final path = "$userId/profile/$userId";
  await Supabase.instance.client.storage.from('user').upload(path,imageFile);
}


