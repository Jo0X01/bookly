import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:bookly/features/home/presentation/view_model/related_books_cubit/related_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RelatedBooksCubit extends Cubit<RelatedBooksState> {
  RelatedBooksCubit(this.repo) : super(RelatedBooksInitialState());
  HomeRepo repo;

  Future<void> getRelatedBooks({required List<String>? auther, required List<String>? category}) async {
    emit(RelatedBooksLoadingState());
    final result = await repo.fetchRelatedBooks(auther: auther, category: category);
    result.fold(
      (failure) => emit(RelatedBooksFailureState(failure.errorMsg)),
      (data) => emit(RelatedBooksSuccessState(data)),
    );
  }
}
