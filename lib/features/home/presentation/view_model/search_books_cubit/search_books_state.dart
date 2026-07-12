
import 'package:bookly/features/home/domain/entities/book_entity.dart';

sealed class SearchBooksState {}

class SearchBooksInitialState extends SearchBooksState {}
class SearchBooksLoadingState extends SearchBooksState {}
class SearchBooksFailureState extends SearchBooksState {
  final String msg;
  SearchBooksFailureState(this.msg);
}

class SearchBooksSuccessState extends SearchBooksState {
  final List<BookEntity> models;
  SearchBooksSuccessState(this.models);
}