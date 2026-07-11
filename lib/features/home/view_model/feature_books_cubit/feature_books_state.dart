
import 'package:bookly/features/home/data/models/book_model/book_model.dart';

sealed class FeatureBooksState {}

class FeatureBooksInitialState extends FeatureBooksState {}
class FeatureBooksLoadingState extends FeatureBooksState {}
class FeatureBooksFailureState extends FeatureBooksState {
  final String msg;
  FeatureBooksFailureState(this.msg);
}

class FeatureBooksSuccessState extends FeatureBooksState {
  final List<BookModel> models;
  FeatureBooksSuccessState(this.models);
}