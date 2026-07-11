
import 'package:bookly/features/home/data/models/book_model/book_model.dart';

sealed class RelatedBooksState {}

class RelatedBooksInitialState extends RelatedBooksState {}
class RelatedBooksLoadingState extends RelatedBooksState {}
class RelatedBooksFailureState extends RelatedBooksState {
  final String msg;
  RelatedBooksFailureState(this.msg);
}

class RelatedBooksSuccessState extends RelatedBooksState {
  final List<BookModel> models;
  RelatedBooksSuccessState(this.models);
}