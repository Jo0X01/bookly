import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/core/services/service_locator.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';
import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:bookly/features/home/presentation/view/screens/details_screen.dart';
import 'package:bookly/features/home/presentation/view/screens/home_screen.dart';
import 'package:bookly/features/home/presentation/view/screens/search_screen.dart';
import 'package:bookly/features/home/presentation/view_model/related_books_cubit/related_books_cubit.dart';
import 'package:bookly/features/home/presentation/view_model/search_books_cubit/search_books_cubit.dart';
import 'package:bookly/features/splash/view/screens/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';

final appRoutes = GoRouter(
  initialLocation: AppRoutes.splashScreen,
  routes: [
    GoRoute(
      path: AppRoutes.splashScreen,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.homeScreen,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.searchScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => SearchBooksCubit(getIt.get<HomeRepo>()),
        child: SearchScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.detailsScreen,
      builder: (context, state) {
        final book = state.extra as BookEntity;
        return BlocProvider(
          create: (context) => RelatedBooksCubit(getIt.get<HomeRepo>())
            ..getRelatedBooks(
              auther: book.auther,
              category: book.category,
            ),
          child: DetailsScreen(book: book),
        );
      },
    ),
  ],
);
