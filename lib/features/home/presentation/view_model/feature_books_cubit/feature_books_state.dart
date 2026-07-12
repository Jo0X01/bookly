

import 'package:bookly/features/home/domain/entities/book_entity.dart';

sealed class FeatureBooksState {}

class FeatureBooksInitialState extends FeatureBooksState {}
class FeatureBooksLoadingState extends FeatureBooksState {}
class FeatureBooksFailureState extends FeatureBooksState {
  final String msg;
  FeatureBooksFailureState(this.msg);
}

class FeatureBooksSuccessState extends FeatureBooksState {
  final List<BookEntity> models;
  FeatureBooksSuccessState(this.models);
}