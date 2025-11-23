import 'package:get_it/get_it.dart';
import 'package:instagram_app/controller/auth/auth_cubit.dart';
import 'package:instagram_app/controller/chat/chat_cubit.dart';
import 'package:instagram_app/controller/home/home_cubit.dart';
import 'package:instagram_app/controller/profile/profile_cubit.dart';
import 'package:instagram_app/core/repository/auth.dart';
import 'package:instagram_app/core/repository/chat.dart';
import 'package:instagram_app/core/repository/home.dart';
import 'package:instagram_app/core/repository/profile.dart';
import 'package:instagram_app/core/web_services/auth.dart';
import 'package:instagram_app/core/web_services/chat.dart';
import 'package:instagram_app/core/web_services/home.dart';
import 'package:instagram_app/core/web_services/profile.dart';


final sl = GetIt.instance;
Future<void> initGetIt() async {
  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerLazySingleton(() => AuthRepository(sl()));
  sl.registerLazySingleton(() => AuthWebService());
/////////////////////////////////////////////////////////
  sl.registerFactory(() => HomeCubit(sl()));
  sl.registerLazySingleton(() => HomeRepository(sl()));
  sl.registerLazySingleton(() => HomeWebService());
/////////////////////////////////////////////////////////
  sl.registerFactory(() => ProfileCubit(sl()));
  sl.registerLazySingleton(() => ProfileRepository(sl()));
  sl.registerLazySingleton(() => ProfileWebService());
/////////////////////////////////////////////////////////
  sl.registerFactory(() => ChatCubit(sl()));
  sl.registerLazySingleton(() => ChatRepository(sl()));
  sl.registerLazySingleton(() => ChatWebService());
}
