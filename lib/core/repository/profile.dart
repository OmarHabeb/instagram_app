import 'package:instagram_app/core/web_services/profile.dart';
import 'package:instagram_app/model/auth/user_model.dart';

class ProfileRepository {
  ProfileWebService profielWebService;
  ProfileRepository(this.profielWebService);

  getProfileImage({required String userId}) {
    return profielWebService.getUserProfileImage(userId: userId);
  }

  getUserData({required String userId}) {
    return profielWebService.getUserData(userId: userId);
  }

  Future updateUserData(UserModel userModel, imageFile) {
    return profielWebService.updateUserData(userModel, imageFile);
  }
}
