import "package:bookly/core/const/app_routes.dart";
import "package:bookly/core/const/app_strings.dart";
import "package:bookly/core/services/hive_service.dart";
import "package:bookly/core/services/service_locator.dart";
import "package:bookly/features/home/domain/entities/book_entity.dart";
import "package:bookly/features/home/domain/repos/home_repo.dart";
import "package:bookly/features/home/presentation/view_model/best_seller_books_cubit/best_seller_books_cubit.dart";
import "package:bookly/features/home/presentation/view_model/feature_books_cubit/feature_books_cubit.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

void main() async {
  setupSingletonRepos();
  await getIt<HiveService>().init(adapters: [BookEntityAdapter()]);

  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              FeatureBooksCubit(getIt.get<HomeRepo>())..getFeatureBooks(),
        ),
        BlocProvider(
          create: (context) => BestSellerBooksStateCubit(getIt.get<HomeRepo>())
            ..getBestSellerBooksState(),
        )
      ],
      child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            primaryColor: Color(AppColors.mainColor),
          ),
          routerConfig: appRoutes),
    );
  }
}
