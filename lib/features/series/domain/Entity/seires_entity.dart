import 'package:hive/hive.dart';
part 'seires_entity.g.dart';

@HiveType(typeId: 1)
class SeriesEntity {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final int seriesId;
  @HiveField(2)
  final String image;
  @HiveField(3)
  final String rating;
  @HiveField(4)
  final double raing5base;
  @HiveField(5)
  final String categoryId;
  @HiveField(6)
  final String lastModified;
  SeriesEntity({
    required this.lastModified,
    required this.name,
    required this.seriesId,
    required this.image,
    required this.rating,
    required this.raing5base,
    required this.categoryId,
  });
}
