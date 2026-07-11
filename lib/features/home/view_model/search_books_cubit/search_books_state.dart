
import 'package:bookly/features/home/data/models/book_model/book_model.dart';

sealed class SearchBooksState {}

class SearchBooksInitialState extends SearchBooksState {}
class SearchBooksLoadingState extends SearchBooksState {}
class SearchBooksFailureState extends SearchBooksState {
  final String msg;
  SearchBooksFailureState(this.msg);
}

class SearchBooksSuccessState extends SearchBooksState {
  final List<BookModel> models;
  SearchBooksSuccessState(this.models);
}