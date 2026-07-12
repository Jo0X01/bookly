import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/presentation/view/widgets/best_book_card_item.dart';
import 'package:bookly/features/home/presentation/view_model/best_seller_books_cubit/best_seller_books_cubit.dart';
import 'package:bookly/features/home/presentation/view_model/best_seller_books_cubit/best_seller_books_state.dart';
import 'package:bookly/shared/widgets/error_custom_widget.dart';
import 'package:bookly/shared/widgets/loading_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BestSellerBooksListView extends StatelessWidget {
  const BestSellerBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BestSellerBooksStateCubit, BestSellerBooksState>(
      builder: (context, state) {
        if (state is BestSellerBooksFailureState) {
          return ErrorCustomWidget(
            msg: state.msg,
            onRetry: BlocProvider.of<BestSellerBooksStateCubit>(
              context,
            ).getBestSellerBooksState,
          );
        }
        if (state is BestSellerBooksSuccessState) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            itemCount: state.models.length,
            itemBuilder: (context, i) {
              final model = state.models[i];
              return BestBookCardItem(
                book: model,
                onTap: () =>
                    context.push(AppRoutes.detailsScreen, extra: model),
              );
            },
          );
        }
        return LoadingCustomWidget();
      },
    );
  }
}
