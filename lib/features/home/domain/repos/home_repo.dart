import 'package:bookly/core/errors/failures.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks();
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks();
  Future<Either<Failure, List<BookEntity>>> searchForBooks({
    required String keyword,
  });
  Future<Either<Failure, List<BookEntity>>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
  });
}
