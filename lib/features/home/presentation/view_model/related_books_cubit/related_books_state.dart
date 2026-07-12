
import 'package:bookly/features/home/domain/entities/book_entity.dart';

sealed class RelatedBooksState {}

class RelatedBooksInitialState extends RelatedBooksState {}
class RelatedBooksLoadingState extends RelatedBooksState {}
class RelatedBooksFailureState extends RelatedBooksState {
  final String msg;
  RelatedBooksFailureState(this.msg);
}

class RelatedBooksSuccessState extends RelatedBooksState {
  final List<BookEntity> models;
  RelatedBooksSuccessState(this.models);
}