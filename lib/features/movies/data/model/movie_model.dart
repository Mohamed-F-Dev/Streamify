import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';

class MovieModel extends MovieEntitiy {
  final int num;
  final String customSid;
  final String directSource;

  MovieModel({
    required this.num,
    required super.name,
    required super.streamType,
    required super.streamId,
    required super.streamIcon,
    required super.rating,
    required super.rating5based,
    required super.added,
    required super.categoryId,
    required super.containerExtension,
    required this.customSid,
    required this.directSource,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      num: json['num'] != null ? int.parse(json['num'].toString()) : 0,
      name: json['name'] ?? "",
      streamType: json['stream_type'] ?? "",
      streamId: json['stream_id'] != null
          ? int.parse(json['stream_id'].toString())
          : 0,
      streamIcon: json['stream_icon'] ?? "",
      rating: json['rating'] != null
          ? double.tryParse(json['rating'].toString()) ?? 0.0
          : 0.0,
      rating5based: json['rating_5based'] != null
          ? double.parse(json['rating_5based'].toString())
          : 0,
      added: json['added'] ?? "",
      categoryId: json['category_id'] ?? "",
      containerExtension: json['container_extension'] ?? "",
      customSid: json['custom_sid'] ?? "",
      directSource: json['direct_source'] ?? "",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'num': num,
      'name': name,
      'stream_type': streamType,
      'stream_id': streamId,
      'stream_icon': streamIcon,
      'rating': rating,
      'rating_5based': rating5based,
      'added': added,
      'category_id': categoryId,
      'container_extension': containerExtension,
      'custom_sid': customSid,
      'direct_source': directSource,
    };
  }
}
