import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/presentation/view/widgets/search_books_list_view.dart';
import 'package:bookly/features/home/presentation/view_model/search_books_cubit/search_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  static const String routeName = AppRoutes.searchScreen;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: IconButton(
                      onPressed: context.pop,
                      icon: const Icon(Icons.close, size: 26),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: SearchBar(
                      leading: Icon(Icons.search, size: 26),
                      hintText: "search for book...",
                      textStyle: WidgetStateProperty.all(
                        TextStyle(fontSize: 16),
                      ),
                      onChanged: BlocProvider.of<SearchBooksCubit>(
                        context,
                      ).getSearchBooks,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                child: SearchBooksListView(enableScroll: true),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
