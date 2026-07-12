import 'dart:async' show Timer;

import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:bookly/features/home/presentation/view_model/search_books_cubit/search_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBooksCubit extends Cubit<SearchBooksState> {
  SearchBooksCubit(this.repo) : super(SearchBooksInitialState());
  HomeRepo repo;
  Timer? _debounce;
  late String lastKeyword;


  Future<void> getSearchBooks([String? keyword]) async {
    _debounce?.cancel();
    keyword ??= lastKeyword;
    if (keyword.trim().isEmpty) {
      emit(SearchBooksInitialState());
      return;
    }
    lastKeyword = keyword;
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      emit(SearchBooksLoadingState());
      final result = await repo.searchForBooks(keyword: keyword!);
      result.fold(
        (failure) => emit(SearchBooksFailureState(failure.errorMsg)),
        (data) => emit(SearchBooksSuccessState(data)),
      );
    });
  }
}
