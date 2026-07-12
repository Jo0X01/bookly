import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:bookly/features/home/presentation/view_model/feature_books_cubit/feature_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeatureBooksCubit extends Cubit<FeatureBooksState> {
  FeatureBooksCubit(this.repo) : super(FeatureBooksInitialState());
  HomeRepo repo;

  Future<void> getFeatureBooks() async {
    emit(FeatureBooksLoadingState());
    final result = await repo.fetchFeaturedBooks();
    result.fold(
      (failure) => emit(FeatureBooksFailureState(failure.errorMsg)),
      (data) => emit(FeatureBooksSuccessState(data)),
    );
  }
}
