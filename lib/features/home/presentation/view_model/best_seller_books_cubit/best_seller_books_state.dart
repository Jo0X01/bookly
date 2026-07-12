import 'package:bookly/features/home/domain/entities/book_entity.dart';

sealed class BestSellerBooksState {}

class BestSellerBooksInitialState extends BestSellerBooksState {}

class BestSellerBooksLoadingState extends BestSellerBooksState {}

class BestSellerBooksFailureState extends BestSellerBooksState {
  final String msg;
  BestSellerBooksFailureState(this.msg);
}

class BestSellerBooksSuccessState extends BestSellerBooksState {
  final List<BookEntity> models;
  BestSellerBooksSuccessState(this.models);
}
