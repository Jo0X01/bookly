import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/core/services/api_service.dart';
import 'package:bookly/core/services/hive_service.dart';
import 'package:bookly/features/home/data/data_source/local/home_local_data_source.dart';
import 'package:bookly/features/home/data/data_source/local/home_local_data_source_imp.dart';
import 'package:bookly/features/home/data/data_source/remote/home_remote_data_source.dart';
import 'package:bookly/features/home/data/data_source/remote/home_remote_data_source_imp.dart';
import 'package:bookly/features/home/data/repos/home_repo_imp.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';
import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupSingletonRepos() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HiveService>(
    HiveService([
      TypedHiveBoxConfig<BookEntity>(AppCacheBoxes.kFeaturedBox),
      TypedHiveBoxConfig<BookEntity>(AppCacheBoxes.kNewestBox),
      TypedHiveBoxConfig<List<BookEntity>>(AppCacheBoxes.kRelatedBox),
      TypedHiveBoxConfig<List<BookEntity>>(AppCacheBoxes.kSearchBox),
    ]),
  );
  getIt.registerSingleton<HomeLocalDataSource>(
    HomeLocalDataSourceImp(hiveService: getIt.get<HiveService>()),
  );
  getIt.registerSingleton<HomeRemoteDataSource>(
    HomeRemoteDataSourceImp(apiService: getIt.get<ApiService>()),
  );
  getIt.registerSingleton<HomeRepo>(
    HomeRepoImp(
      homeLocalDataSource: getIt.get<HomeLocalDataSource>(),
      homeRemoteDataSource: getIt.get<HomeRemoteDataSource>(),
    ),
  );
}
