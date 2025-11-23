import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_app/controller/auth/auth_cubit.dart';
import 'package:instagram_app/controller/chat/chat_cubit.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/network/global/dio.dart';
import 'package:instagram_app/core/network/local/shared_preference.dart';
import 'package:instagram_app/core/notificaton/notification.dart';
import 'package:instagram_app/core/services/firebase%20service.dart';
import 'package:instagram_app/core/services/services_locator.dart';
import 'package:instagram_app/firebase_options.dart';
import 'package:instagram_app/view/auth/screen/sign_in_screen.dart';
import 'package:instagram_app/view/home/navigation_bar_screen.dart';
import 'package:instagram_app/welcome_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  initGetIt();
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.cachIntialization();
  await EasyLocalization.ensureInitialized();

  await Supabase.initialize(
    url: 'https://hszmgnpwrfnmptjushli.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imhzem1nbnB3cmZubXB0anVzaGxpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc1MzA4NjgsImV4cCI6MjA3MzEwNjg2OH0.BrzHr2nuLL7kYv0UeZjFsfpFCIs8jPp8IT59XXXPuog',
  );
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await DioHelper.initDioHelper();

  // await FirebaseMessaging.instance.getToken().then((value) {
  //   log(value.toString());
  // });

  GetServerKey.getServerKeyToken();

  NotificationLocal.init();
  AwesomeNotifications().initialize(null, [
    NotificationChannel(
      channelKey: "firebase",
      channelName: "firebase",
      channelDescription: "notification for firebase",
      importance: NotificationImportance.High,
      playSound: true,
      channelShowBadge: true,
      enableVibration: true,
      enableLights: true,
    ),
  ]);

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale("en"),
      startLocale: Locale("en"),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthCubit>()),
        BlocProvider(create: (context) => sl<HomeCubit>()),
        BlocProvider(create: (context) => sl<ProfileCubit>()),
        BlocProvider(create: (context) => sl<ChatCubit>()),
      ],
      child: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: Size(430, 932),
            minTextAdapt: true,
            splitScreenMode: true,
            child: MaterialApp(
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              debugShowCheckedModeBanner: false,
              title: 'Instagram',
              theme: ThemeData.light().copyWith(
                bottomNavigationBarTheme: BottomNavigationBarThemeData(
                  selectedItemColor: Colors.black,
                  unselectedItemColor: Colors.grey,
                ),
                iconButtonTheme: IconButtonThemeData(
                  style: ButtonStyle(
                    iconColor: WidgetStatePropertyAll(Colors.black),
                  ),
                ),
              ),
              darkTheme: ThemeData.dark().copyWith(
                scaffoldBackgroundColor: Colors.black,
                bottomNavigationBarTheme: BottomNavigationBarThemeData(
                  backgroundColor: Colors.black,
                  selectedItemColor: Colors.white,
                  unselectedItemColor: Colors.grey,
                ),
              ),
              themeMode: ProfileCubit.get(context).isDark
                  ? ThemeMode.dark
                  : ThemeMode.light,
              home: CacheHelper.getData(key: "uId") != null
                  ? NavigationBarScreeen()
                  : SignInScreen(),
            ),
          );
        },
      ),
    );
  }
}
