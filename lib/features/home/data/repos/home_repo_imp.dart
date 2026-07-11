import 'package:bookly/core/errors/failures.dart';
import 'package:bookly/core/services/api_service.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImp implements HomeRepo {
  final ApiService apiService;

  HomeRepoImp(this.apiService);

  @override
  Future<Either<Failure, List<BookModel>>> fetchBestSellerBooks() async {
    try {
      final result = await apiService.get(
        endpoints: "volumes",
        queryParameters: {
          "filtering": "free-ebooks",
          "q": "fiction",
          "orderBy": "newest",
          "maxResults": 15,
        },
      );
      Set<BookModel> models = {};
      for (var item in result.data["items"]) {
        models.add(BookModel.fromJson(item));
      }
      return right(models.toList());
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchFeaturedBooks() async {
    try {
      final result = await apiService.get(
        endpoints: "volumes",
        queryParameters: {
          "filtering": "free-ebooks",
          "q": "subject:Programming",
          "orderBy": "relevance",
          "maxResults": 30,
        },
      );
      Set<BookModel> models = {};
      for (var item in result.data["items"]) {
        models.add(BookModel.fromJson(item));
      }
      return right(models.toList());
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> fetchRelateBooks({
    required List<String>? auther,
    required List<String>? category,
  }) async {
    try {
      final result = await apiService.get(
        endpoints: "volumes",
        queryParameters: {
          "filtering": "free-ebooks",
          "q":
              'inauthor:"${auther?.join(',')}",subject:"${category?.join(',')}"',
          "orderBy": "relevance",
          "maxResults": 30,
        },
      );
      Set<BookModel> models = {};
      for (var item in result.data["items"]) {
        models.add(BookModel.fromJson(item));
      }
      return right(models.toList());
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookModel>>> searchForBooks({
    required String keyword,
  }) async {
    try {
      final result = await apiService.get(
        endpoints: "volumes",
        queryParameters: {
          "filtering": "free-ebooks",
          "q": keyword,
          "orderBy": "relevance",
          "maxResults": 30,
        },
      );
      Set<BookModel> models = {};
      for (var item in result.data["items"]) {
        models.add(BookModel.fromJson(item));
      }
      return right(models.toList());
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
