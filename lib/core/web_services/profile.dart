
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileWebService {
  userId() {
    return CacheHelper.getData(key: "uId");
  }

  getUserProfileImage({required String userId}) {
    final String path = "$userId/profile/$userId";
    return Supabase.instance.client.storage
        .from('user image')
        .getPublicUrl(path);
  }

  getUserData({required String userId}) {
    return FirebaseFirestore.instance.collection('User').doc(userId).get();
  }

  Future updateUserData(UserModel userModel,  imageFile) async {
    final path = "${userId()}/profile/${userId()}";
    if (imageFile != null) {
      Supabase.instance.client.storage
          .from('user image')
          .update(path, imageFile);

      var newImgae = Supabase.instance.client.storage
          .from('user image')
          .getPublicUrl(path);

      await FirebaseFirestore.instance
          .collection('User')
          .doc(userId())
          .update({"User Profile Image": newImgae});

     
    }else{
 await FirebaseFirestore.instance
          .collection('User')
          .doc(userId())
          .update(userModel.toJsonForUpdate());

    }
  }
}
