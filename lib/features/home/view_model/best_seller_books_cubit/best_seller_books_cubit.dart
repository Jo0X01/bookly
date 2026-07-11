import 'package:bookly/features/home/data/repos/home_repo_imp.dart';
import 'package:bookly/features/home/view_model/best_seller_books_cubit/best_seller_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerBooksStateCubit extends Cubit<BestSellerBooksState> {
  BestSellerBooksStateCubit(this.repo) : super(BestSellerBooksInitialState());
  HomeRepoImp repo;

  Future<void> getBestSellerBooksState() async {
    emit(BestSellerBooksLoadingState());
    final result = await repo.fetchBestSellerBooks();
    result.fold(
      (failure) => emit(BestSellerBooksFailureState(failure.errorMsg)),
      (data) => emit(BestSellerBooksSuccessState(data)),
    );
  }
}
