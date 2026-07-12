
import 'package:bookly/features/home/domain/entities/book_entity.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeaturedBooks();
  Future<List<BookEntity>> fetchNewestBooks();
  Future<List<BookEntity>> searchForBooks({required String keyword});
  Future<List<BookEntity>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
  });
}
