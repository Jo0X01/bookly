import 'package:bookly/core/errors/failures.dart';
import 'package:bookly/features/home/data/data_source/local/home_local_data_source.dart';
import 'package:bookly/features/home/data/data_source/remote/home_remote_data_source.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';
import 'package:bookly/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImp implements HomeRepo {
  final HomeRemoteDataSource homeRemoteDataSource;
  final HomeLocalDataSource homeLocalDataSource;

  HomeRepoImp({
    required this.homeLocalDataSource,
    required this.homeRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks() async {
    try {
      var result = await homeLocalDataSource.fetchNewestBooks();
      if (result.isEmpty) {
        result = await homeRemoteDataSource.fetchNewestBooks();
        await homeLocalDataSource.saveToCacheNewestBooks(result);
      }
      return right(result);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks() async {
    try {
      var result = await homeLocalDataSource.fetchFeaturedBooks();
      if (result.isEmpty) {
        result = await homeRemoteDataSource.fetchFeaturedBooks();
        await homeLocalDataSource.saveToCacheFeaturedBooks(result);
      }
      return right(result);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
  }) async {
    try {
      var result = await homeLocalDataSource.fetchRelatedBooks(
        auther: auther,
        category: category,
      );
      if (result.isEmpty) {
        result = await homeRemoteDataSource.fetchRelatedBooks(
          auther: auther,
          category: category,
        );
        await homeLocalDataSource.saveToCacheRelatedBooks(
          auther: auther,
          category: category,
          books: result,
        );
      }
      return right(result);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> searchForBooks({
    required String keyword,
  }) async {
    try {
      var result = await homeLocalDataSource.searchForBooks(keyword: keyword);
      if (result.isEmpty) {
        result = await homeRemoteDataSource.searchForBooks(keyword: keyword);
        await homeLocalDataSource.saveToCacheSearchBook(
          keyword: keyword,
          books: result,
        );
      }
      return right(result);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
