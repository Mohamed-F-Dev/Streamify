import 'package:hive_flutter/hive_flutter.dart';

part 'movie_entitiy.g.dart';

@HiveType(typeId: 2)
class MovieEntitiy {
  @HiveField(0)
  final String name;
  @HiveField(1)
  final String streamType;
  @HiveField(2)
  final int streamId;
  @HiveField(3)
  final String streamIcon;
  @HiveField(4)
  final double rating;
  @HiveField(5)
  final double rating5based;
  @HiveField(6)
  final String added;
  @HiveField(7)
  final String categoryId;
  @HiveField(8)
  final String containerExtension;

  MovieEntitiy({
    required this.name,
    required this.streamType,
    required this.streamId,
    required this.streamIcon,
    required this.rating,
    required this.rating5based,
    required this.added,
    required this.categoryId,
    required this.containerExtension,
  });
}
