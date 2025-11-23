import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/helpers/navigation_helper.dart';
import 'package:instagram_app/model/auth/user_model.dart';
import 'package:instagram_app/view/home/search/user_profile_screen.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});
  TextEditingController textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(10.r),
        margin: EdgeInsets.only(top: 40.r),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                HomeCubit.get(context).search(value);
              },
              decoration: InputDecoration(
                  hintText: "Search".tr(),
                  filled: true,
                  fillColor: Color.fromARGB(255, 27, 27, 27),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 27, 27, 27),
                      )),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 27, 27, 27),
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 27, 27, 27),
                      ))),
            ),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                HomeCubit cubit = HomeCubit.get(context);
                List<UserModel> Users = [];
                if (state is SearchSate) {
                  Users = cubit.searchUserModel;
                } else {
                  Users = cubit.allUsers;
                }
                if (state is GetAllUsersLoadingState) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: Users.length,
                  itemBuilder: (BuildContext context, int index) {
                    return cubit.allUsers[index].id != cubit.userId()
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  NavigationHelper.goTo(
                                      context, UserProfileScreen(index: index));
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      height: 60.h,
                                      width: 60.w,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                              image: NetworkImage(cubit
                                                  .allUsers[index]
                                                  .userProfileImage
                                                  .toString()),
                                              fit: BoxFit.cover)),
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Text(cubit.allUsers[index].userName
                                        .toString()),
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  cubit
                                      .follow(
                                          currentUserId: cubit.userId(),
                                          wannaToFollowId: cubit
                                              .allUsers[index].id
                                              .toString(),
                                          index: index)
                                      .then((onValue) {
                                    ProfileCubit.get(context).getUserData();
                                  });
                                },
                                child: cubit.allUsers[index].whoFollowMe!
                                        .contains(cubit.userId())
                                    ? Container(
                                        width: 90.w,
                                        height: 30.h,
                                        decoration: BoxDecoration(
                                            color: Colors.grey,
                                            borderRadius:
                                                BorderRadius.circular(10.r)),
                                        child: Center(
                                          child: Text("Following".tr()),
                                        ),
                                      )
                                    : Container(
                                        width: 90.w,
                                        height: 30.h,
                                        decoration: BoxDecoration(
                                            color: Colors.blue,
                                            borderRadius:
                                                BorderRadius.circular(10.r)),
                                        child: Center(
                                          child: Text("Follow".tr()),
                                        ),
                                      ),
                              ),
                            ],
                          )
                        : SizedBox();
                  },
                  separatorBuilder: (BuildContext context, int index) {
                    return SizedBox(
                      height: 10.h,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    ));
  }
}
