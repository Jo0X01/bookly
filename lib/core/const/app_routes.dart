import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/core/services/service_locator.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/data/repos/home_repo_imp.dart';
import 'package:bookly/features/home/view/screens/details_screen.dart';
import 'package:bookly/features/home/view/screens/home_screen.dart';
import 'package:bookly/features/home/view_model/related_books_cubit/related_books_cubit.dart';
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
      path: AppRoutes.detailsScreen,
      builder: (context, state) {
        final book = state.extra as BookModel;
        return BlocProvider(
          create: (context) => RelatedBooksCubit(getIt.get<HomeRepoImp>())
            ..getRelatedBooks(
              auther: book.volumeInfo?.authors,
              category: book.volumeInfo?.categories,
            ),
          child: DetailsScreen(book: book),
        );
      },
    ),
  ],
);
