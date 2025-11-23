import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:instagram_app/model/home/post_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeWebService {
  Future addPost({
    required File imageFile,
    required String userId,
    required String caption,
  }) async {
    String path;
    if (imageFile.path.contains(".mp4")) {
      path = "$userId/posts/${userId}_${DateTime.now()}_reel";
    } else {
      path = "$userId/posts/${userId}_${DateTime.now()}";
    }
    await Supabase.instance.client.storage.from('user').upload(path, imageFile);
    final icUrl = Supabase.instance.client.storage
        .from('user')
        .getPublicUrl(path);
    setPost(caption: caption, id: userId, imageUrl: icUrl);
  }

  //////////////////////////////////////////////////////////////////////
  Future addStory({required File imageFile, required String userId}) async {
    String path;
    if (imageFile.path.contains(".mp4")) {
      path = "$userId/story/${userId}_${DateTime.now()}_reel";
    } else {
      path = "$userId/story/${userId}_${DateTime.now()}";
    }
    await Supabase.instance.client.storage.from('user').upload(path, imageFile);
    final icUrl = Supabase.instance.client.storage
        .from('user')
        .getPublicUrl(path);
    setStory(id: userId, imageUrl: icUrl);
  }

  getAllPosts() {
    return FirebaseFirestore.instance.collection('all posts').get();
  }

  getAllUsers() async {
    return await FirebaseFirestore.instance.collection('User').get();
  }

  getAllReels() {
    return FirebaseFirestore.instance.collection('all reels').get();
  }

  getAllStorys() {
    return FirebaseFirestore.instance.collection('All storys').get();
  }

  /////////////////////////////////////////////////////////////////////////////////
  Future like({
    required String userId,
    required String postId,
    required String type,
  }) async {
    final DocumentReference<Map<String, dynamic>> postRef;
    if (type == "post") {
      postRef = FirebaseFirestore.instance.collection("all posts").doc(postId);
    } else {
      postRef = FirebaseFirestore.instance.collection("all reels").doc(postId);
    }

    final snapshot = await postRef.get();
    List likedBy = snapshot.data()?['whoLike'] ?? [];
    if (likedBy.contains(userId)) {
      await postRef.update({
        'whoLike': FieldValue.arrayRemove([userId]),
        'Likes number': FieldValue.increment(-1),
      });
    } else {
      await postRef.update({
        'whoLike': FieldValue.arrayUnion([userId]),
        'Likes number': FieldValue.increment(1),
      });
    }
  }

  Likes({required String postId, required String type}) async {
    final DocumentReference<Map<String, dynamic>> postRef;
    if (type == "reel") {
      postRef = FirebaseFirestore.instance.collection("all reels").doc(postId);
    } else {
      postRef = FirebaseFirestore.instance.collection("all posts").doc(postId);
    }

    final snapshot = await postRef.get();
    int likesNumber = snapshot.data()?['Likes number'] ?? 0;
    List whoLike = snapshot.data()?['whoLike'] ?? [];
    return {"whoLike": whoLike, "likesNumber": likesNumber};
  }

  /////////////////////////////////////////////////////////////////////////
  Future follow({
    required String currentUserId,
    required String wannaToFollowId,
  }) async {
    final anotherUser = FirebaseFirestore.instance
        .collection("User")
        .doc(wannaToFollowId);
    final currentUser = FirebaseFirestore.instance
        .collection("User")
        .doc(currentUserId);
    final snapshot = await anotherUser.get();
    List followBy = snapshot.data()?['whoFollowMe'] ?? [];
    if (followBy.contains(currentUserId)) {
      await anotherUser.update({
        'whoFollowMe': FieldValue.arrayRemove([currentUserId]),
        'followers': FieldValue.increment(-1),
      });
      await currentUser.update({'following': FieldValue.increment(-1)});
      await currentUser.update({
        'whoIFollow': FieldValue.arrayRemove([wannaToFollowId]),
      });
    } else {
      await anotherUser.update({
        'whoFollowMe': FieldValue.arrayUnion([currentUserId]),
        'followers': FieldValue.increment(1),
      });
      await currentUser.update({'following': FieldValue.increment(1)});
      await currentUser.update({
        'whoIFollow': FieldValue.arrayUnion([wannaToFollowId]),
      });
    }
  }

  followData({
    required String currentUserId,
    required String wannaToFollowId,
  }) async {
    final anotherUser = FirebaseFirestore.instance
        .collection("User")
        .doc(wannaToFollowId);
    final snapshot = await anotherUser.get();
    int followers = snapshot.data()?['followers'] ?? 0;
    List whoFollowMe = snapshot.data()?['whoFollowMe'] ?? [];
    return {"followers": followers, "whoFollowMe": whoFollowMe};
  }

  Future expiredStorys() async {
    final now = DateTime.now();
    final cutoff = now.subtract(
      Duration(minutes: 3),
    ); // Adjust the duration as needed

    final querySnapshot = await FirebaseFirestore.instance
        .collection('All storys')
        .where('createAt', isLessThan: cutoff)
        .get();

    for (final doc in querySnapshot.docs) {
      await FirebaseFirestore.instance
          .collection('All storys')
          .doc(doc.id)
          .delete();
    }
  }
}

//add post to database
////////////////////////////////////
void setPost({String? caption, String? imageUrl, String? id}) {
  PostModel postModel;
  String postId = "$id${DateTime.now()}";
  String postName;
  String postType;
  if (imageUrl!.contains("reel")) {
    postName = "${postId}_reel";
    postModel = PostModel(
      caption: caption,
      imageUrl: imageUrl,
      userId: id,
      postId: postName,
    );

    postType = "all reels";
  } else {
    postName = postId;
    postModel = PostModel(
      caption: caption,
      imageUrl: imageUrl,
      userId: id,
      postId: postName,
    );
    postType = "all posts";
  }

  FirebaseFirestore.instance.collection('User').doc(id).update({
    "posts": FieldValue.increment(1),
  });
  FirebaseFirestore.instance
      .collection(postType)
      .doc(postName)
      .set(postModel.toJson());
}

///////////////////////////////////////////////////////////////////////
void setStory({String? caption, String? imageUrl, String? id}) {
  PostModel postModel;
  String postId = "$id${DateTime.now()}";
  String postName;
  if (imageUrl!.contains("reel")) {
    postName = "${postId}_reel";
    postModel = PostModel(
      caption: caption,
      imageUrl: imageUrl,
      userId: id,
      postId: postName,
    );
  } else {
    postName = postId;
    postModel = PostModel(
      caption: caption,
      imageUrl: imageUrl,
      userId: id,
      postId: postName,
      time: Timestamp.fromDate(DateTime.now()),
    );
  }

  FirebaseFirestore.instance
      .collection("All storys")
      .doc(postName)
      .set(postModel.toJson());
}
