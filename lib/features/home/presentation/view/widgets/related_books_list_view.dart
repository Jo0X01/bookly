import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';
import 'package:bookly/features/home/presentation/view/widgets/feature_book_card_item.dart';
import 'package:bookly/features/home/presentation/view_model/related_books_cubit/related_books_cubit.dart';
import 'package:bookly/features/home/presentation/view_model/related_books_cubit/related_books_state.dart';
import 'package:bookly/shared/widgets/error_custom_widget.dart';
import 'package:bookly/shared/widgets/loading_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RelatedBooksListView extends StatelessWidget {
  const RelatedBooksListView({super.key, required this.currentBook});

  final BookEntity currentBook;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RelatedBooksCubit, RelatedBooksState>(
      builder: (context, state) {
        if (state is RelatedBooksFailureState) {
          return ErrorCustomWidget(
            msg: state.msg,
            onRetry: () =>
                BlocProvider.of<RelatedBooksCubit>(context).getRelatedBooks(
                  auther: currentBook.auther,
                  category: currentBook.category,
                ),
          );
        }
        if (state is RelatedBooksSuccessState) {
          final books = state.models;
          return AspectRatio(
            aspectRatio: 4 / 1.5,
            child: ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: books.length,
              itemBuilder: (context, i) => FeatureBookCardItem(
                canPlay: false,
                width: MediaQuery.of(context).size.width / 4,
                onTap: () =>
                    context.push(AppRoutes.detailsScreen, extra: books[i]),
                image: books[i].imageUrl,
              ),
            ),
          );
        }
        return LoadingCustomWidget();
      },
    );
  }
}
