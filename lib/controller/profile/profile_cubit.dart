import 'dart:developer';
import 'dart:io';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/core/repository/profile.dart';
import 'package:instagram_app/model/auth/user_model.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileRepository profileRepository;
  ProfileCubit(this.profileRepository) : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  UserModel userModel = UserModel();
  bool isDark = true;
  userId() {
    return CacheHelper.getData(key: "uId");
  }

  getUserData() {
    emit(GetUserDataLoadingState());
    profileRepository.getUserData(userId: userId()).then((value) {
      userModel = UserModel.formJson(value.data());
      log(userModel.name.toString());
      emit(GetUserDataSuccessState());
    }).catchError((onError) {
      emit(GetUserDataFiledState());
      log(onError);
    });
  }

  ////////////////////////////////
  ///set user profile
  final ImagePicker _picker = ImagePicker();
  XFile? imageProfilePath;
  File? imageProfileFile ;
  Future pickUserImage() async {
    emit(PickImageLoadingState());
    imageProfilePath = await _picker.pickImage(source: ImageSource.gallery);
    imageProfileFile = File(imageProfilePath!.path);
    emit(PickImageSuccessState());
  }

  ////////////////////////////////////////////////////////////////////////
//// update user data
  Future updateUserData(UserModel userModel , )  async{
    try {
      emit(UpdateUserDataLoading());
       profileRepository.updateUserData(
        userModel,
        imageProfileFile
      );
      emit(UpdateUserDataSuccess());
    } catch (onError) {
      emit(UpdateUserDataFailed());
      log(onError.toString());
    }
  }



  void changeTheme() {
    isDark = !isDark;
    // CacheHelper.setData(key: "theme" , value: isDark);
    emit(ChangeThemeMode());
  }
 
}
