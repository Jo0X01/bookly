import 'package:bookly/features/home/data/models/book_model/book_model.dart';

sealed class BestSellerBooksState {}

class BestSellerBooksInitialState extends BestSellerBooksState {}

class BestSellerBooksLoadingState extends BestSellerBooksState {}

class BestSellerBooksFailureState extends BestSellerBooksState {
  final String msg;
  BestSellerBooksFailureState(this.msg);
}

class BestSellerBooksSuccessState extends BestSellerBooksState {
  final List<BookModel> models;
  BestSellerBooksSuccessState(this.models);
}
