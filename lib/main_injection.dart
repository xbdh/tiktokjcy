import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiktokjcy/common/manager/session_manager.dart';
import 'package:tiktokjcy/common/service/api/dio_client.dart';
import 'package:tiktokjcy/common/service/api/rest_dio_client.dart';
import 'package:tiktokjcy/common/service/api/user_service.dart';
import 'package:tiktokjcy/screen/auth_screen/change_password_screen/change_password_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/app_cubit.dart';
import 'package:tiktokjcy/screen/auth_screen/cubit/is_login_cubit.dart';
import 'package:tiktokjcy/screen/auth_screen/forgot_password_screen/forgot_password_screen.dart';
import 'package:tiktokjcy/screen/auth_screen/login_screen/login/login_bloc.dart';
import 'package:tiktokjcy/screen/auth_screen/sign_up_screen/sign_up/sign_up_bloc.dart';
import 'package:tiktokjcy/screen/profile_screen/profile_screen.dart';
import 'package:tiktokjcy/screen/setting_screen/edit_profile_screen/edit_profile_screen.dart';

final getIt = GetIt.instance;
Future<void> inject_init() async {
  final dio = Dio(
    BaseOptions(
      //baseUrl: 'http://192.168.10.6:3003/',
      //baseUrl: 'http://198.18.0.1:3003/',
      baseUrl: 'http://192.168.10.6:3003/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  dio.interceptors.add(PrettyDioLogger(
    requestHeader: true,
    requestBody: true,
    responseBody: true,
  ),);

  // init firebase auth
  final firebaseAuth = FirebaseAuth.instance;

  final SharedPreferencesAsync asyncPrefs = SharedPreferencesAsync();


  // Initialize dependencies with lazy loading
  getIt.registerLazySingleton<Dio>(() => dio);
  getIt.registerLazySingleton<FirebaseAuth>(() => firebaseAuth);
  getIt.registerLazySingleton<SharedPreferencesAsync>(() => asyncPrefs);

  getIt.registerLazySingleton<DioClient>(() => DioClient(dio: getIt()));
  getIt..registerLazySingleton<RestDioClient>(
    () => RestDioClient(getIt<Dio>()),
  );
  getIt.registerLazySingleton<UserService>(
      () => UserService(restDioClient: getIt(), sessionManager: getIt<SessionManager>()),
  );

  getIt.registerFactory<SignUpBloc>(() => SignUpBloc(
    firebaseAuth: getIt<FirebaseAuth>(),
    userService: getIt<UserService>(),),
    );
    getIt.registerLazySingleton<SessionManager>(
    () => SessionManager(sharedPreferences: getIt<SharedPreferencesAsync>()),
  );
    getIt.registerFactory<LoginBloc>(() => LoginBloc(
      userService: getIt<UserService>(),
      firebaseAuth: getIt<FirebaseAuth>(),
    ),);

  getIt.registerFactory<ForgotPasswordBloc>(() => ForgotPasswordBloc(
    userService: getIt<UserService>(),
    firebaseAuth: getIt<FirebaseAuth>(),
  ),);
  getIt.registerFactory<ChangePasswordBloc>(() => ChangePasswordBloc(
    userService: getIt<UserService>(),
    firebaseAuth: getIt<FirebaseAuth>(),
  ),); 

  getIt.registerFactory<IsLoginCubit>(() => IsLoginCubit(
    sessionManager: getIt<SessionManager>(),
  ),);

// getIt.registerFactory<AppCubit>(() => AppCubit(
//     sessionManager: getIt<SessionManager>(),
//   ),);
//   getIt.registerFactory<ProfileBloc>(() => ProfileBloc(userService: getIt()),); 
//   getIt.registerFactory<EditProfileBloc>(() => EditProfileBloc(),);
  // getIt.registerFactory<AppCubit>(() => AppCubit(
  //   sessionManager: getIt<SessionManager>(),
  // ),);

  
}
