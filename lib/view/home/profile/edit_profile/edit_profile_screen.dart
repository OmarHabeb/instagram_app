import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:instagram_app/view/home/profile/edit_profile/profile_field.dart';


class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({super.key});
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var cubit = ProfileCubit.get(context);
    _emailController.text = cubit.userModel.email ?? "";
    _nameController.text = cubit.userModel.name ?? "";
    _usernameController.text = cubit.userModel.userName ?? "";
    _bioController.text = cubit.userModel.bio ?? "";
    _phoneController.text = cubit.userModel.phoneNumber ?? "";
    _genderController.text = cubit.userModel.gander ?? "";
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Cancel".tr(),
                        style: TextStyle(color: Colors.grey, fontSize: 16.sp),
                      )),
                  Text(
                    "Edit Profile".tr(),
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                      onPressed: () {
                        UserModel userModel = UserModel(
                          name: _nameController.text,
                          userName: _usernameController.text,
                          phoneNumber: _phoneController.text,
                          gander: _genderController.text,
                          bio: _bioController.text,
                          email: _emailController.text,
                        );
                        cubit
                            .updateUserData(
                          userModel,
                        )
                            .then((onValue) {
                          cubit.getUserData();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Update is done"),
                            ),
                          );
                        });
                      },
                      child: Text(
                        "Done".tr(),
                        style: TextStyle(color: Colors.blue, fontSize: 16.sp),
                      )),
                ],
              ),
              SizedBox(
                height: 15.h,
              ),
              BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                if (state is PickImageLoadingState) {
                  return CircularProgressIndicator();
                } else if (state is PickImageSuccessState) {
                  return Container(
                    height: 80.h,
                    width: 80.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: FileImage(cubit.imageProfileFile!),
                            fit: BoxFit.fill)),
                  );
                } else {
                  return Container(
                    width: 80.w,
                    height: 80.h,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: NetworkImage(
                                cubit.userModel.userProfileImage.toString()),
                            fit: BoxFit.fill)),
                  );
                }
              }),
              SizedBox(
                height: 10.h,
              ),
              TextButton(
                  onPressed: () {
                    cubit.pickUserImage();
                  },
                  child: Text(
                    "Change Profile Photo".tr(),
                    style: TextStyle(color: Colors.blue),
                  )),
              ProfileField(
                label: "Name".tr(),
                controller: _nameController,
              ),
              ProfileField(
                label: "Username".tr(),
                controller: _usernameController,
              ),
              ProfileField(
                label: "Bio".tr(),
                controller: _bioController,
              ),
              SizedBox(height: 15.h),
              Divider(
                color: Colors.grey,
              ),
              SizedBox(height: 15.h),
              Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 260.w,
                  child: InkWell(
                      onTap: () {},
                      child: Text(
                        "Switch to Professional Account".tr(),
                        style: TextStyle(color: Colors.blue, fontSize: 16.sp),
                      )),
                ),
              ),
              SizedBox(height: 20.h),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Private Information",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold),
                  )),
              ProfileField(
                label: "Email".tr(),
                controller: _emailController,
              ),
              ProfileField(
                label: "Phone".tr(),
                controller: _phoneController,
              ),
              ProfileField(
                label: "Gender".tr(),
                controller: _genderController,
              )
            ],
          ),
        ),
      ),
    );
  }
}
