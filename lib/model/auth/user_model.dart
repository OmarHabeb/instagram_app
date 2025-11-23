class UserModel {
  String? id;
  String? fcmToken;
  String? name;
  String? userName;
  String? bio;
  String? email;
  String? phoneNumber;
  String? gander;
  int? following;
  int? followers;
  int? posts;
  String? userProfileImage;
  List? whoFollowMe;
  List? whoIFollow;
  UserModel(
      {this.id,
      this.email,
      this.name,
      this.userName,
      this.followers = 0,
      this.following = 0,
      this.userProfileImage,
      this.posts = 0,
      this.bio,
      this.phoneNumber,
      this.gander,
      this.whoFollowMe,
      this.whoIFollow,
      this.fcmToken});
  UserModel.formJson(Map<String, dynamic> json) {
    name = json["name"];
    userName = json["UserName"];
    bio = json["Bio"];
    phoneNumber = json["Phone Number"];
    gander = json["Gender"];
    id = json["id"];
    fcmToken = json["fcmToken"];
    email = json["email"];
    followers = json["followers"];
    following = json["following"];
    userProfileImage = json["User Profile Image"];
    posts = json["posts"];
    whoFollowMe = json['whoFollowMe'] ?? [];
    whoIFollow = json['whoIFollow'] ?? [];
  }
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "UserName": userName,
      "Bio": bio,
      "Phone Number": phoneNumber,
      "id": id,
      "fcmToken": fcmToken,
      "email": email,
      "followers": followers,
      "following": following,
      "User Profile Image": userProfileImage,
      "posts": posts,
      "Gender": gander,
      "whoFollowMe": whoFollowMe,
      "whoIFollow": whoIFollow
    };
  }

  Map<String, dynamic> toJsonForUpdate() {
    return {
      "name": name,
      "email": email,
      "UserName": userName,
      "Phone Number": phoneNumber,
      "Bio": bio,
      "Gender": gander
    };
  }
}
