import 'dart:io';

import 'package:instagram_app/core/web_services/home.dart';

class HomeRepository {
  HomeWebService homeWebService;
  HomeRepository(this.homeWebService);

  getAllPost() {
    return homeWebService.getAllPosts();
  }
   getAllReel() {
    return homeWebService.getAllReels();
  }
     getAllUsers()async{
    return await homeWebService.getAllUsers();
  }
    getAllStorys() {
    return homeWebService.getAllStorys();
  }

  addPost(
      {required String userId,
      required File imageFile , required String caption , }) async {
    return homeWebService.addPost(
        imageFile: imageFile,
        userId: userId, caption: caption, 
        
      );
  }


  addStory(
      {required String userId,
      required File imageFile , }) async {
    return homeWebService.addStory(
        imageFile: imageFile,
        userId: userId, 
        
      );
  }
  Future like({required String userId,required String postId ,required String Type})async{
   await homeWebService.like(postId:postId , userId: userId, type: Type );
  }
  likes({required String postId ,required String Type})async{
 return await homeWebService.Likes(postId:postId ,type: Type );
  }
Future follow({required String currentUserId ,required String wannaToFollowId})async{
  await homeWebService.follow(currentUserId: currentUserId, wannaToFollowId: wannaToFollowId);
  }
  followData({required String currentUserId ,required String wannaToFollowId})async{
 return await homeWebService.followData(currentUserId: currentUserId, wannaToFollowId: wannaToFollowId);
  }
  Future expiredStorys()async{
    await homeWebService.expiredStorys();
  }

}
