import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/features/home/presentation/view/widgets/feature_book_card_item.dart';
import 'package:bookly/features/home/presentation/view_model/feature_books_cubit/feature_books_cubit.dart';
import 'package:bookly/features/home/presentation/view_model/feature_books_cubit/feature_books_state.dart';
import 'package:bookly/shared/widgets/error_custom_widget.dart';
import 'package:bookly/shared/widgets/loading_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FeatureBooksListView extends StatelessWidget {
  const FeatureBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeatureBooksCubit, FeatureBooksState>(
      builder: (context, state) {
        if (state is FeatureBooksFailureState) {
          return ErrorCustomWidget(
            msg: state.msg,
            onRetry: BlocProvider.of<FeatureBooksCubit>(
              context,
            ).getFeatureBooks,
          );
        }
        if (state is FeatureBooksSuccessState) {
          return AspectRatio(
            aspectRatio: 2.5 / 1.5,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.models.length,
              itemBuilder: (context, i) => FeatureBookCardItem(
                width: MediaQuery.of(context).size.width / 2.5,
                isFirst: i == 0,
                onTap: () =>
                    context.push(AppRoutes.detailsScreen, extra: state.models[i]),
                image: state.models[i].imageUrl,
              ),
            ),
          );
        }
        return LoadingCustomWidget();
      },
    );
  }
}
