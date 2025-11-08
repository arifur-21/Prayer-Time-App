import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_it/get_it.dart';
import 'package:prayer_time_app/data/repository/prayer_time_repository_impl.dart';
import 'package:prayer_time_app/domain/repository/prayer_time_repository.dart';
import 'package:prayer_time_app/domain/use_case/get_prayer_time_use_case/get_prayer_time_use_case.dart';
import 'package:prayer_time_app/presentation/bloc/post_bloc/PostBloc.dart';
import 'package:prayer_time_app/presentation/bloc/prayer_time_bloc.dart';
import 'package:prayer_time_app/presentation/getx/payer_time_controller.dart';
import 'package:prayer_time_app/presentation/getx/post/post_controller.dart';
import 'package:prayer_time_app/presentation/getx/post/post_screen.dart';
import 'package:prayer_time_app/presentation/getx/prayer_time_screen.dart';
import 'package:prayer_time_app/presentation/registration/view/registration_page.dart';
import 'package:prayer_time_app/presentation/screens/home_screen.dart';
import 'package:prayer_time_app/presentation/screens/prayer_time_screen.dart' hide PostPage;

import 'data/network/base_api_service.dart';
import 'data/network/pagination/pagination_helper.dart';
import 'data/network/remote_data_source.dart';
import 'domain/entity/Post.dart';
import 'domain/use_case/post_use_case.dart';
import 'main.dart' as di;

final sl = GetIt.instance;
void main() async{

   WidgetsFlutterBinding.ensureInitialized();

  //initialize dependencies
  initDependencies();

  //serviceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RegistrationPage()
    );
  }
}



void serviceLocator() {

  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<BaseApiService>(() => RemoteDataSource(sl()));

  sl.registerLazySingleton<PrayerTimeRepository>(
          () => PrayerTimeRepositoryImpl(baseApiService: sl<BaseApiService>()));



  sl.registerLazySingleton(() => GetPrayerTimeUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetPostsUseCase(repository: sl()));

  //pagination
  sl.registerFactory<PaginationHelper<Post>>(() => PaginationHelper<Post>(
    fetchFunction: (page, limit) => sl<GetPostsUseCase>().execute(page, limit),
  ));

  sl.registerFactory(() => PrayerTimeBloc(prayerTimeUseCase: sl()));
  sl.registerFactory(()=> PostBloc( paginationHelper: sl()));


  Get.lazyPut<PrayerTimeController>(
        () => PrayerTimeController(prayerTimeUseCase: sl<GetPrayerTimeUseCase>()),
  );

  // Pagination helper inject
  Get.lazyPut<PaginationHelper<Post>>(
        () => PaginationHelper<Post>(
      fetchFunction: (page, limit) => di.sl<GetPostsUseCase>().execute(page, limit),
    ),
  );

/*
  // Controller inject
  Get.lazyPut<PostController>(
        () => PostController(paginationHelper: Get.find<PaginationHelper<Post>>()),
  );
*/


}




/// ✅ GetX Service Locator Setup
void initDependencies() {
  // ----------- 🌐 Network Layer -----------
  Get.lazyPut<Dio>(() => Dio(), fenix: true);

  Get.lazyPut<BaseApiService>(() => RemoteDataSource(Get.find<Dio>()), fenix: true);

  // ----------- 🏗 Repository Layer -----------
  Get.lazyPut<PrayerTimeRepository>(
        () => PrayerTimeRepositoryImpl(baseApiService: Get.find<BaseApiService>()),
    fenix: true,
  );

  // ----------- 💡 Use Cases -----------
  Get.lazyPut<GetPrayerTimeUseCase>(
        () => GetPrayerTimeUseCase(repository: Get.find<PrayerTimeRepository>()),
    fenix: true,
  );

  Get.lazyPut<GetPostsUseCase>(
        () => GetPostsUseCase(repository: Get.find<PrayerTimeRepository>()),
    fenix: true,
  );

  // ----------- 🔄 Pagination Helper -----------
  Get.lazyPut<PaginationHelper<Post>>(
        () => PaginationHelper<Post>(
      fetchFunction: (page, limit) =>
          Get.find<GetPostsUseCase>().execute(page, limit),
    ),
    fenix: true,
  );

  // ----------- 🧠 Controllers -----------
  Get.lazyPut<PrayerTimeController>(
        () => PrayerTimeController(prayerTimeUseCase: Get.find<GetPrayerTimeUseCase>()),
    fenix: true,
  );

  Get.lazyPut<PostController>(
        () => PostController(paginationHelper: Get.find<PaginationHelper<Post>>()),
    fenix: true,
  );
}
