import 'package:bookly/core/services/api_service.dart';
import 'package:bookly/features/home/data/data_source/remote/home_remote_data_source.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/domain/entities/book_entity.dart';

class HomeRemoteDataSourceImp implements HomeRemoteDataSource {
  final ApiService apiService;
  HomeRemoteDataSourceImp({required this.apiService});

  @override
  Future<List<BookEntity>> fetchFeaturedBooks() async {
    final result = await apiService.get(
      endpoints: "volumes",
      queryParameters: {
        "filtering": "free-ebooks",
        "q": "fiction",
        "orderBy": "newest",
        "maxResults": 15,
      },
    );
    List<BookEntity> models = parseBooksModels(result);
    return models;
  }

  @override
  Future<List<BookEntity>> fetchNewestBooks() async {
    final result = await apiService.get(
      endpoints: "volumes",
      queryParameters: {
        "filtering": "free-ebooks",
        "q": "fiction",
        "orderBy": "newest",
        "maxResults": 15,
      },
    );
    List<BookEntity> models = parseBooksModels(result);
    return models;
  }

  @override
  Future<List<BookEntity>> fetchRelatedBooks({
    required List<String>? auther,
    required List<String>? category,
  }) async {
    final result = await apiService.get(
      endpoints: "volumes",
      queryParameters: {
        "filtering": "free-ebooks",
        "q": 'inauthor:"${auther?.join(',')}",subject:"${category?.join(',')}"',
        "orderBy": "relevance",
        "maxResults": 30,
      },
    );
    List<BookEntity> models = parseBooksModels(result);
    return models;
  }

  @override
  Future<List<BookEntity>> searchForBooks({required String keyword}) async {
    final result = await apiService.get(
      endpoints: "volumes",
      queryParameters: {
        "filtering": "free-ebooks",
        "q": keyword,
        "orderBy": "relevance",
        "maxResults": 30,
      },
    );
    List<BookEntity> models = parseBooksModels(result);
    return models;
  }

  List<BookEntity> parseBooksModels(Map<String, dynamic> result) {
    List<BookEntity> models = [];
    for (var item in result["items"]) {
      models.add(BookModel.fromJson(item));
    }
    return models;
  }
}
