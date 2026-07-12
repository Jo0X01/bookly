import 'package:hive/hive.dart';

part 'book_entity.g.dart';

@HiveType(typeId: 0)
class BookEntity {
  @HiveField(0)
  final String? bookId;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final List<String>? auther;

  @HiveField(3)
  final List<String>? category;

  @HiveField(4)
  final String? imageUrl;

  @HiveField(5)
  final String? previewUrl;

  @HiveField(6)
  final String? rate;

  @HiveField(7)
  final int? views;

  @HiveField(8)
  final double? price;

  BookEntity({
    required this.bookId,
    required this.title,
    required this.auther,
    required this.category,
    required this.imageUrl,
    required this.previewUrl,
    required this.rate,
    required this.views,
    required this.price,
  });
}
