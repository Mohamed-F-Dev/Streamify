import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';

class SeriesDetilsModel extends SeriesDetilsEntity {
  SeriesDetilsModel({
    required super.seasons,
    required super.info,
    required super.episodes,
  });
  factory SeriesDetilsModel.formJson(Map<String, dynamic> jsondata) {
    final Map<String, List<SubEpisodeModel>> episode = {};
    if (jsondata["episodes"] != null) {
      (jsondata["episodes"] as Map<String, dynamic>).forEach((key, value) {
        final list = (value as List)
            .map((e) => SubEpisodeModel.fromjson(e))
            .toList();
        episode[key] = list;
      });
    }

    return SeriesDetilsModel(
      seasons: jsondata["seasons"] != null
          ? (jsondata["seasons"] as List)
                .map((e) => SubSeasonModel.fromJson(e))
                .toList()
          : [],
      info: jsondata["info"] != null
          ? SubInfoModel.fromjson(jsondata["info"])
          : SubinfoEntitiy(
              date: "",
              name: "",
              cover: "",
              plot: "",
              cast: "",
              director: "",
              genre: "",
              rating: "",
              ratingbased: 0,
              youtubeTrailer: "",
              episodeRunTime: "",
            ),
      episodes: episode,
    );
  }
}

//=================================SeasonModel
class SubSeasonModel extends SubSeasonsEntity {
  final String airdata;

  final String overview;
  final int seasonNumper;
  final String coverbig;

  SubSeasonModel({
    required super.id,
    required super.name,
    required super.voteAverage,
    required super.cover,
    required super.eposideCount,
    required this.airdata,
    required this.overview,
    required this.seasonNumper,
    required this.coverbig,
  });
  factory SubSeasonModel.fromJson(Map<String, dynamic> json) {
    return SubSeasonModel(
      id: json["id"] != null ? int.parse(json["id"].toString()) : 0,
      name: json["name"] ?? "",
      voteAverage: json["vote_average"] != null
          ? double.parse(json["vote_average"].toString())
          : 0.0,
      cover: json["cover"] ?? "",
      eposideCount: json["episode_count"] != null
          ? int.parse(json["episode_count"].toString())
          : 0,
      airdata: json["air_date"] ?? "",
      overview: json["overview"] ?? "",
      seasonNumper: json["season_number"] != null
          ? double.parse(json["season_number"].toString()).toInt()
          : 0,
      coverbig: json["cover_big"] ?? "",
    );
  }
}

//=============================================infoModel
class SubInfoModel extends SubinfoEntitiy {
  final String lastModified;
  final String categoryid;
  SubInfoModel({
    required super.date,
    required this.lastModified,
    required this.categoryid,
    required super.name,
    required super.cover,
    required super.plot,
    required super.cast,
    required super.director,
    required super.genre,
    required super.rating,
    required super.ratingbased,
    required super.youtubeTrailer,
    required super.episodeRunTime,
  });
  factory SubInfoModel.fromjson(Map<String, dynamic> jsondata) {
    return SubInfoModel(
      date: jsondata["releaseDate"] ?? "",
      lastModified: jsondata["last_modified"] ?? "",
      categoryid: jsondata["category_id"] ?? "",
      name: jsondata["name"] ?? "",
      cover: jsondata["cover"] ?? "",
      plot: jsondata["plot"] ?? "",
      cast: jsondata["cast"] ?? "",
      director: jsondata["director"] ?? "",
      genre: jsondata["genre"] ?? "",
      rating: jsondata["rating"] != null ? jsondata["rating"].toString() : "",
      ratingbased: jsondata["rating_5based"] != null
          ? double.parse(jsondata["rating_5based"].toString()).toInt()
          : 0,
      youtubeTrailer: jsondata["youtube_trailer"] ?? "",
      episodeRunTime: jsondata["episode_run_time"] ?? "",
    );
  }
}

class SubEpisodeModel extends SubEpisodeEntity {
  SubEpisodeModel({
    required super.id,
    required super.title,
    required super.containerExtention,
    required super.info,
  });
  factory SubEpisodeModel.fromjson(Map<String, dynamic> jsonData) {
    return SubEpisodeModel(
      id: jsonData["id"] ?? "",
      title: jsonData["title"] ?? "",
      containerExtention: jsonData["container_extension"] ?? "",
      info: jsonData["info"] != null
          ? jsonData["info"] is List
                ? (jsonData["info"] as List).isNotEmpty
                      ? SubEpisoinfomodel.fromjson(
                          ((jsonData["info"] as List).first),
                        )
                      : SubEpisoinfomodel.fromjson({})
                : SubEpisoinfomodel.fromjson(jsonData["info"])
          : SubinfoEntitiyepisodes(
              tmdbId: "",
              plot: "",
              duration: "",
              image: "",
              rating: 0.0,
              season: "",
            ),
    );
  }
}

class SubEpisoinfomodel extends SubinfoEntitiyepisodes {
  final String releasedate;
  final int durationsecs;
  SubEpisoinfomodel({
    required this.releasedate,
    required this.durationsecs,
    required super.tmdbId,
    required super.plot,
    required super.duration,
    required super.image,
    required super.rating,
    required super.season,
  });
  factory SubEpisoinfomodel.fromjson(Map<String, dynamic> jsondata) {
    return SubEpisoinfomodel(
      releasedate: jsondata["releasedate"] ?? "",
      durationsecs: jsondata["duration_secs"] != null
          ? double.parse(jsondata["duration_secs"].toString()).toInt()
          : 0,
      tmdbId: jsondata["tmdb_id"] != null ? jsondata["tmdb_id"].toString() : "",
      plot: jsondata["plot"] ?? "",
      duration: jsondata["duration"] ?? "",
      image: jsondata["movie_image"] ?? "",
      rating: jsondata["rating"] != null
          ? double.tryParse(jsondata["rating"].toString()) ?? 0.0
          : 0.0,
      season: jsondata["season"] != null ? jsondata["season"].toString() : "",
    );
  }
}
