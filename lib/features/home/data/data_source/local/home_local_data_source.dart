import 'package:bookly/features/home/domain/entities/book_entity.dart';

abstract class HomeLocalDataSource {
  Future<List<BookEntity>> fetchFeaturedBooks();
  Future<void> saveToCacheFeaturedBooks(List<BookEntity> books);
  Future<List<BookEntity>> fetchNewestBooks();
  Future<void> saveToCacheNewestBooks(List<BookEntity> books);
  Future<List<BookEntity>> searchForBooks({required String keyword});
  Future<void> saveToCacheSearchBook({
    required String keyword,
    required List<BookEntity> books,
  });
  Future<List<BookEntity>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category
  });
  Future<void> saveToCacheRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
    required List<BookEntity> books,
  });
}
