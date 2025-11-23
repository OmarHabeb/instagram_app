import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/core/repository/home.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:instagram_app/model/home/post_model.dart';

import 'package:meta/meta.dart';
import 'package:video_player/video_player.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeRepository homeRepository;
  HomeCubit(this.homeRepository) : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);
  List<VideoPlayerController> userControllers = [];
  List<VideoPlayerController> allControllers = [];

  List<PostModel> userPosts = [];
  List<PostModel> userReels = [];

  List<PostModel> allPosts = [];
  List<PostModel> allReels = [];

  List<PostModel> allStorys = [];
  List<UserModel> haveStory = [];
  List<UserModel> allUsers = [];

  userId() {
    return CacheHelper.getData(key: "uId");
  }

  expiredStorys() {
    homeRepository.expiredStorys().then((onValue) {
      getAllStroys();
    });
    emit(ExpiredStorysChecker());
  }

  //////////////////////////////
  ///posts and reels
  getAllPosts() async {
    emit(GetAllPostsLoadingState());
    QuerySnapshot data = await homeRepository.getAllPost();
    allPosts = data.docs.map((doc) {
      return PostModel.formJson(doc.data() as Map<String, dynamic>);
    }).toList();

    emit(GetAllPostsSuccessState());
  }

  getAllReels() async {
    emit(GetAllReelsLoadingState());
    QuerySnapshot data = await homeRepository.getAllReel();
    allReels = data.docs.map((doc) {
      return PostModel.formJson(doc.data() as Map<String, dynamic>);
    }).toList();

    playVideos(controllerType: 'all');
    emit(GetAllReelsSuccessState());
  }

  getUserPosts({required String userId}) {
    emit(GetUserPostsLoadingState());
    userPosts.clear();

    for (int i = 0; i < allPosts.length; i++) {
      if (allPosts[i].userId == userId) {
        userPosts.add(allPosts[i]);
      }
    }
    emit(GetUserPostsSuccessState());
  }

  getUserReels({required String userId}) {
    emit(GetUserReelsLoadingState());
    userReels.clear();
    userControllers.clear();
    for (int i = 0; i < allReels.length; i++) {
      if (allReels[i].userId == userId) {
        userReels.add(allReels[i]);
      }
    }
    playVideos(controllerType: 'user');
    emit(GetUserReelsSuccessState());
  }

/////////////////////////////////////////////////////////
  ///story
  getAllStroys() async {
    allStorys.clear();
    haveStory.clear();
    emit(GetAllStorysLoadingState());
    QuerySnapshot data = await homeRepository.getAllStorys();
    allStorys = data.docs.map((doc) {
      return PostModel.formJson(doc.data() as Map<String, dynamic>);
    }).toList();

    for (int i = 0; i < allStorys.length; i++) {
      for (int j = 0; j < allUsers.length; j++) {
        if (allStorys[i].userId == allUsers[j].id) {
          haveStory.add(allUsers[j]);
        }
      }
    }

    emit(GetAllStorysSuccessState());
  }

////////////////////////////////////////

  void playVideos({required String controllerType}) {
    emit(PlayVideoLoadingState());
    if (controllerType == "user") {
      userControllers.clear();
      for (int i = 0; i < userReels.length; i++) {
        userControllers.add(VideoPlayerController.networkUrl(
            Uri.parse(userReels[i].imageUrl.toString())));
        userControllers[i].initialize();
        emit(PlayVideoSuccessState());
      }
    } else {
      allControllers.clear();

      for (int i = 0; i < allReels.length; i++) {
        allControllers.add(VideoPlayerController.networkUrl(
            Uri.parse(allReels[i].imageUrl.toString())));
        allControllers[i].initialize();
        emit(PlayVideoSuccessState());
      }
    }
  }

  /////////////////////////////////
  ///uploade post

  final ImagePicker _picker = ImagePicker();

  File? PostFile;

  Future picker({required String type}) async {
    emit(PickLoadingState());
    if (type == "post") {
      XFile? PostPath;
      PostPath = await _picker.pickMedia();
      PostFile = File(PostPath!.path);
    } else if (type == "story") {
      XFile? storyPath;
      storyPath = await _picker.pickMedia();
      storyFile = File(storyPath!.path);
    }
    emit(PickSuccessState());
  }

  Future uploadPost({required String caption}) async {
    emit(UploadPostLoadingState());
    await homeRepository.addPost(
      userId: userId(),
      imageFile: PostFile!,
      caption: caption,
    );
    emit(UploadPostSuccessState());
  }

//////////////////////////////////////////////////////////////
  File? storyFile;
  Future uploadstory() async {
    emit(UploadStoryLoadingState());
    await homeRepository.addStory(
      userId: userId(),
      imageFile: storyFile!,
    );
    emit(UploadStorySuccessState());
  }

//////////////////////////////////////////////////////////////
  getAllUserData() async {
    emit(GetAllUsersLoadingState());
    QuerySnapshot data = await homeRepository.getAllUsers();
    allUsers = data.docs.map((doc) {
      return UserModel.formJson(doc.data() as Map<String, dynamic>);
    }).toList();
    emit(GetAllUsersSuccessState());
  }

  String postDetails(int index, String display) {
    if (display == "name") {
      for (int i = 0; i < allUsers.length; i++) {
        if (allUsers[i].id == allPosts[index].userId) {
          return allUsers[i].userName.toString();
        }
      }
    } else if (display == "image") {
      for (int i = 0; i < allUsers.length; i++) {
        if (allUsers[i].id == allPosts[index].userId) {
          return allUsers[i].userProfileImage.toString();
        }
      }
    }

    return "";
  }

  String reelDetails(int index, String display) {
    if (display == "name") {
      for (int i = 0; i < allUsers.length; i++) {
        if (allUsers[i].id == allReels[index].userId) {
          return allUsers[i].userName.toString();
        }
      }
    }
    if (display == "image") {
      for (int i = 0; i < allUsers.length; i++) {
        if (allUsers[i].id == allReels[index].userId) {
          return allUsers[i].userProfileImage.toString();
        }
      }
    }
    return "";
  }

  Future like(
      {required String postId,
      required String type,
      required int index}) async {
    await homeRepository
        .like(userId: userId(), postId: postId, Type: type)
        .then((onValue) async {
      Map r = await homeRepository.likes(postId: postId, Type: type);
      if (type == "post") {
        allPosts[index].likesNumber = r["likesNumber"];
        allPosts[index].whoLike = r["whoLike"];
      } else {
        allReels[index].likesNumber = r["likesNumber"];
        allReels[index].whoLike = r["whoLike"];
      }
      emit(LikeDone());
    });
  }

  Future follow({
    required String currentUserId,
    required String wannaToFollowId,
    required int index,
  }) async {
    await homeRepository
        .follow(currentUserId: currentUserId, wannaToFollowId: wannaToFollowId)
        .then((onValue) async {
      Map r = await homeRepository.followData(
          currentUserId: currentUserId, wannaToFollowId: wannaToFollowId);
      allUsers[index].followers = r["followers"];
      allUsers[index].whoFollowMe = r["whoFollowMe"];

      emit(FollowDon());
    });
  }

  List<UserModel> searchUserModel = [];
  void search(String text) {
    searchUserModel = allUsers
        .where(
            (user) => user.userName!.toLowerCase().contains(text.toLowerCase()))
        .toList();
    emit(SearchSate());
  }
}
