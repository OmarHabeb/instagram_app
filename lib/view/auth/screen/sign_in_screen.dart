import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/auth/auth_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/view/auth/screen/sign_up_screen.dart';
import 'package:instagram_app/view/auth/widget/text_field_widget.dart';
import 'package:instagram_app/view/home/navigation_bar_screen.dart';

class SignInScreen extends StatelessWidget {
  SignInScreen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var cubit = AuthCubit.get(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15.r),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // InkWell(
              //   onTap: () {
              //     EasyLocalization.of(context)!.currentLocale == Locale("en")
              //         ? EasyLocalization.of(context)!.setLocale(Locale("ar"))
              //         : EasyLocalization.of(context)!.setLocale(Locale("en"));
              //   },
              //   child: Icon(Icons.add_ic_call),
              // ),
              Container(
                width: 244.w,
                height: 68.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: ProfileCubit.get(context).isDark
                        ? AssetImage("assets/instagram text logo.png")
                        : AssetImage("assets/instagram text logo light.png"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: emailController,
                text: 'Email'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your email'.tr();
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                controller: passwordController,
                text: 'Password'.tr(),
                validator: (String value) {
                  if (value.isEmpty) {
                    return 'Please enter your Password'.tr();
                  }
                  return null;
                },
                obscureText: false,
              ),
              SizedBox(height: 20.h),
              BlocListener<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is LoginSuccessState) {
                    NavigationHelper.goOffAll(context, NavigationBarScreeen());
                  } else if (state is LoginFailedState) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Please try again")));
                  }
                },
                child: InkWell(
                  onTap: () {
                    cubit.login(
                      email: emailController.text,
                      password: passwordController.text,
                    );
                  },
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Text(
                        'Sign In'.tr(),
                        style: TextStyle(color: Colors.white, fontSize: 20.sp),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              TextButton(
                onPressed: () {
                  NavigationHelper.goTo(context, SignUpScreen());
                },
                child: Text("Sign Up".tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
