import 'package:bookly/features/home/data/repos/home_repo_imp.dart';
import 'package:bookly/features/home/view_model/related_books_cubit/related_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RelatedBooksCubit extends Cubit<RelatedBooksState> {
  RelatedBooksCubit(this.repo) : super(RelatedBooksInitialState());
  HomeRepoImp repo;

  Future<void> getRelatedBooks({required List<String>? auther, required List<String>? category}) async {
    emit(RelatedBooksLoadingState());
    final result = await repo.fetchRelateBooks(auther: auther, category: category);
    result.fold(
      (failure) => emit(RelatedBooksFailureState(failure.errorMsg)),
      (data) => emit(RelatedBooksSuccessState(data)),
    );
  }
}
