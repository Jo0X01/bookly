import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/view/widgets/best_book_card_item.dart';
import 'package:bookly/features/home/view_model/search_books_cubit/search_books_cubit.dart';
import 'package:bookly/features/home/view_model/search_books_cubit/search_books_state.dart';
import 'package:bookly/shared/widgets/error_custom_widget.dart';
import 'package:bookly/shared/widgets/loading_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchBooksListView extends StatelessWidget {
  const SearchBooksListView({super.key, this.enableScroll = false});
  final bool enableScroll;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBooksCubit, SearchBooksState>(
      builder: (context, state) {
        if (state is SearchBooksFailureState) {
          return ErrorCustomWidget(
            msg: state.msg,
            onRetry: BlocProvider.of<SearchBooksCubit>(context).getSearchBooks,
          );
        }
        if (state is SearchBooksSuccessState) {
          return ListView.builder(
            shrinkWrap: enableScroll ? true : false,
            physics: enableScroll ? null : const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: state.models.length,
            itemBuilder: (context, i) {
              final model = state.models[i];
              return BestBookCardItem(
                image: model.volumeInfo?.imageLinks?.thumbnail ?? "unknown",
                rate: 0,
                title: model.volumeInfo?.title ?? "UnKnown Title",
                authers: (model.volumeInfo?.authors ?? []),
                price: model.saleInfo?.saleability ?? "free",
                views: model.volumeInfo?.pageCount ?? 0,
                onTap: () =>
                    context.push(AppRoutes.detailsScreen, extra: model),
              );
            },
          );
        }
        return Expanded(child: LoadingCustomWidget());
      },
    );
  }
}
