import 'package:bookly/core/const/app_strings.dart';
import 'package:bookly/core/services/hive_service.dart';
import 'package:bookly/features/home/data/data_source/local/home_local_data_source.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';

class HomeLocalDataSourceImp implements HomeLocalDataSource {
  final HiveService hiveService;
  HomeLocalDataSourceImp({required this.hiveService});

  @override
  Future<List<BookEntity>> fetchFeaturedBooks() async {
    return await hiveService.getAll<BookEntity>(AppCacheBoxes.kFeaturedBox);
  }

  @override
  Future<void> saveToCacheFeaturedBooks(List<BookEntity> books) async {
    await hiveService.clear<BookEntity>(AppCacheBoxes.kFeaturedBox);
    await hiveService.addAll<BookEntity>(books, AppCacheBoxes.kFeaturedBox);
  }

  @override
  Future<List<BookEntity>> fetchNewestBooks() async {
    return await hiveService.getAll<BookEntity>(AppCacheBoxes.kNewestBox);
  }

  @override
  Future<void> saveToCacheNewestBooks(List<BookEntity> books) async {
    await hiveService.clear<BookEntity>(AppCacheBoxes.kNewestBox);
    await hiveService.addAll<BookEntity>(books, AppCacheBoxes.kNewestBox);
  }

  @override
  Future<List<BookEntity>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
  }) async {
    final id = auther?[0] ?? category?[0];
    if (id == null) return [];
    return hiveService.get<List<BookEntity>>(id, AppCacheBoxes.kRelatedBox) ??
        [];
  }

  @override
  Future<void> saveToCacheRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
    required List<BookEntity> books,
  }) async {
    final id = auther?[0] ?? category?[0];
    if (id == null) return;
    await hiveService.delete<List<BookEntity>>(id, AppCacheBoxes.kRelatedBox);
    await hiveService
        .put<List<BookEntity>>(id, books, AppCacheBoxes.kRelatedBox);
  }

  @override
  Future<List<BookEntity>> searchForBooks({required String keyword}) async {
    return hiveService.get<List<BookEntity>>(
          keyword,
          AppCacheBoxes.kSearchBox,
        ) ??
        [];
  }

  @override
  Future<void> saveToCacheSearchBook({
    required String keyword,
    required List<BookEntity> books,
  }) async {
    await hiveService.delete<List<BookEntity>>(
        keyword, AppCacheBoxes.kSearchBox);
    await hiveService.put<List<BookEntity>>(
        keyword, books, AppCacheBoxes.kSearchBox);
  }
}
