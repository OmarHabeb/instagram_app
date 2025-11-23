
import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  int? likesNumber;
  int? commentNumber;
  String? caption;
  String? imageUrl;
  String? userId;
  String? postId;
  List? whoLike;
  Timestamp?  time;

  PostModel(
      {this.likesNumber =0,
      this.commentNumber = 0 ,
      this.caption,
      this.imageUrl,
      this.userId,
      this.postId,
      this.whoLike,
      this.time
  });

  PostModel.formJson(Map<String, dynamic> json) {
   
    likesNumber = json['Likes number'];
    commentNumber = json['Comment number'];
    caption = json['Caption'];
    imageUrl = json['ImageUrl'];
    userId = json['userId'];
    postId = json['postId'];
    whoLike = json['whoLike']?? [];
    time =json["createAt"];

  }
  Map<String, dynamic> toJson() {
    return {
      'Likes number': likesNumber,
      'Comment number': commentNumber,
      'Caption': caption,
      'ImageUrl': imageUrl,
      'userId': userId,
      'postId': postId,
      'whoLike': whoLike,
      "createAt" : time,
    };
  }
}
