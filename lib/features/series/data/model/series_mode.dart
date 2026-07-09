import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';

class SeriesModel extends SeriesEntity {
  final int num;
  final String plot;
  final String cast;
  final String director;
  final String genre;
  final String releaseDate;
  final List<String> backdropPath;
  final String youtubeTrailer;
  final String episodeRunTime;

  SeriesModel({
    required this.num,
    required super.name,
    required super.seriesId,
    required super.image,
    required this.plot,
    required this.cast,
    required this.director,
    required this.genre,
    required this.releaseDate,
    required super.lastModified,
    required super.rating,
    required this.backdropPath,
    required this.youtubeTrailer,
    required this.episodeRunTime,
    required super.categoryId,
    required super.raing5base,
  });

  factory SeriesModel.fromJson(Map<String, dynamic> json) {
    return SeriesModel(
      num: json['num'] != null
          ? double.parse(json['num'].toString()).toInt()
          : 0,
      name: json['name'] ?? "",
      seriesId: json['series_id'] != null
          ? double.parse(json['series_id'].toString()).toInt()
          : 0,
      image: json['cover'] ?? "",
      plot: json['plot'] ?? "",
      cast: json['cast'] ?? "",
      director: json['director'] ?? "",
      genre: json['genre'] ?? "",
      releaseDate: json['releaseDate'] != null
          ? json['releaseDate'].toString()
          : "",
      lastModified: json['last_modified'] ?? "",
      rating: json['rating'] != null ? json['rating'].toString() : "",
      backdropPath: json['backdrop_path'].cast<String>(),
      youtubeTrailer: json['youtube_trailer'] ?? "",
      episodeRunTime: json['episode_run_time'] ?? "",
      categoryId: json['category_id'] ?? "",
      raing5base: json['rating_5based'] != null
          ? double.parse(json['rating_5based'].toString())
          : 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['num'] = num;
    data['name'] = name;
    data['series_id'] = seriesId;
    data['cover'] = image;
    data['plot'] = plot;
    data['cast'] = cast;
    data['director'] = director;
    data['genre'] = genre;
    data['releaseDate'] = releaseDate;
    data['last_modified'] = lastModified;
    data['rating'] = rating;
    data['rating_5based'] = raing5base;
    data['backdrop_path'] = backdropPath;
    data['youtube_trailer'] = youtubeTrailer;
    data['episode_run_time'] = episodeRunTime;
    data['category_id'] = categoryId;
    return data;
  }
}
