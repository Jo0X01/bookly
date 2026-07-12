import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:bookly/features/home/presentation/view_model/best_seller_books_cubit/best_seller_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerBooksStateCubit extends Cubit<BestSellerBooksState> {
  BestSellerBooksStateCubit(this.repo) : super(BestSellerBooksInitialState());
  HomeRepo repo;

  Future<void> getBestSellerBooksState() async {
    emit(BestSellerBooksLoadingState());
    final result = await repo.fetchNewestBooks();
    result.fold(
      (failure) => emit(BestSellerBooksFailureState(failure.errorMsg)),
      (data) => emit(BestSellerBooksSuccessState(data)),
    );
  }
}
