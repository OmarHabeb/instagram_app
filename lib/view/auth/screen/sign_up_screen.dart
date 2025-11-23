import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/auth/auth_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/auth/screen/sign_in_screen.dart';
import 'package:instagram_app/view/auth/widget/text_field_widget.dart';

import '../../../controller/profile/profile_cubit.dart';
class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController userNameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var cubit = AuthCubit.get(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(right: 20.w, left: 20.w, top: 250.h),
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  EasyLocalization.of(context)!.currentLocale == Locale("en")
                      ? EasyLocalization.of(context)!.setLocale(Locale("ar"))
                      : EasyLocalization.of(context)!.setLocale(Locale("en"));
                },
                child: Icon(Icons.add_ic_call),
              ),
              Container(
                width: 244.w,
                height: 68.h,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: ProfileCubit.get(context).isDark
                                ? AssetImage("assets/instagram text logo.png")
                                : AssetImage(
                                    "assets/instagram text logo light.png"),
                        fit: BoxFit.fill)),
              ),
              SizedBox(
                height: 20.h,
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  BlocBuilder<AuthCubit, AuthState>(builder: (context, state) {
                    if (state is SetUserProfileImageLoadingState) {
                      return CircularProgressIndicator();
                    } else if (state is SetUserProfileImageSuccessState) {
                      return Container(
                        height: 80.h,
                        width: 80.w,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: FileImage(cubit.imageFile!),
                                fit: BoxFit.fill)),
                      );
                    } else {
                      return Container(
                        width: 80.w,
                        height: 80.h,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: AssetImage('assets/profile.jpg'),
                                fit: BoxFit.fill)),
                      );
                    }
                  }),
                  Positioned(
                    bottom: -18,
                    right: 13,
                    child: Center(
                      child: IconButton(
                        icon: Icon(
                          Icons.add_circle,
                          color: Colors.blue,
                          size: 30.r,
                        ),
                        onPressed: () {
                          cubit.pickUserImage();
                        },
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 20.h,
              ),
              CustomTextField(
                controller: nameController,
                text: 'Name'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(
                height: 20.h,
              ),
              CustomTextField(
                controller: userNameController,
                text: 'UserName'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your UserName';
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(
                height: 20.h,
              ),
              CustomTextField(
                controller: emailController,
                text: 'Email'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your email';
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(
                height: 20.h,
              ),
              CustomTextField(
                controller: passwordController,
                text: 'Password'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your Password';
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(
                height: 20.h,
              ),
              InkWell(
                onTap: () {
                  if(cubit.imageFile != null){
                     cubit
                      .register(
                          email: emailController.text,
                          password: passwordController.text,
                          name: nameController.text,
                          imageFile: cubit.imageFile!, userName: userNameController.text)
                      .then((onValue) {
                    NavigationHelper.goTo(context, SignInScreen());
                  });
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                            content: Text("Please pick your profile image".tr()), 
                           
                          ),
                        );
                  }
                 
                },
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 50.h,
                  decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(5)),
                  child: Center(
                    child: Text(
                      'Sign Up'.tr(),
                      style: TextStyle(color: Colors.white, fontSize: 20.sp),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 20.h,
              ),
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("aleardy have an account? Sign in".tr()))
            ],
          ),
        ),
      ),
    );
  }
}
