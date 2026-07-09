import 'package:nova_flix/features/movies/domain/entity/movie_detils_entity.dart';

class MovieDetilsModel extends MovieDetilsEntity {
  MovieDetilsModel({required super.info, required super.movieData});
  factory MovieDetilsModel.fromjson(final Map<String, dynamic> json) {
    return MovieDetilsModel(
      movieData: json["movie_data"] != null
          ? MovieDataModel.fromJson(json["movie_data"])
          : null,
      info: json["info"] != null ? MovieInfo.fromJson(json["info"]) : null,
    );
  }
}

class MovieInfo extends InfoEntity {
  final int durationSecs;
  final String actors;
  final String age;
  final List<String> backdropPaths;
  final List<VideoInfo> video;
  final List<AudioInfo> audio;
  final int bitrate;

  MovieInfo({
    required this.video,
    required super.tmdbId,
    required super.name,
    required super.description,
    required super.coverBig,
    required super.movieImage,
    required super.tmdbUrl,
    required super.youtubeTrailer,
    required super.rating,
    required super.releasedate,
    required super.duration,
    required super.country,
    required super.director,
    required super.cast,
    required super.genre,
    required this.actors,
    required this.durationSecs,
    required this.age,
    required this.backdropPaths,
    required this.bitrate,
    required this.audio,
  });

  factory MovieInfo.fromJson(final Map<String, dynamic> json) {
    return MovieInfo(
      tmdbUrl: json['tmdb_url'] ?? '',
      tmdbId: json['tmdb_id'] != null ? json['tmdb_id'].toString() : '',
      name: json['name'] ?? '',
      coverBig: json['cover_big'] ?? '',
      movieImage: json['movie_image'] ?? '',
      releasedate: json['releasedate'] ?? '',
      duration: json['duration'] ?? '',
      durationSecs: json['duration_secs'] ?? 0,
      youtubeTrailer: json['youtube_trailer'] ?? '',
      director: json['director'] ?? '',
      actors: json['actors'] ?? '',
      cast: json['cast'] ?? '',
      description: json['plot'] ?? '',
      age: json['age'] ?? '',
      country: json['country'] ?? 'unknown',
      genre: json['genre'] ?? '',
      rating: double.tryParse(json['rating']?.toString() ?? '0.0') ?? 0.0,
      backdropPaths:
          (json['backdrop_path'] as List?)
              ?.map((final e) => e.toString())
              .toList() ??
          [],
      video: json['video'] != null
          ? (json['video'] is List
                ? (json['video'] as List)
                      .map((final v) => VideoInfo.fromJson(v))
                      .toList()
                : [VideoInfo.fromJson(json['video'])])
          : [],
      audio: json['audio'] != null
          ? (json['audio'] is List
                ? (json['audio'] as List)
                      .map((final e) => AudioInfo.fromJson(e))
                      .toList()
                : [AudioInfo.fromJson(json['audio'])])
          : [],
      bitrate: json['bitrate'] ?? 0,
    );
  }
}

//====================movi data
class MovieDataModel extends MovieDataEntitiy {
  final String added;
  final String customSid;
  final String directSource;

  MovieDataModel({
    required this.customSid,
    required super.name,
    required this.added,
    required this.directSource,
    required super.streamId,
    required super.categoryId,
    required super.containerExtension,
  });

  factory MovieDataModel.fromJson(final Map<String, dynamic> json) {
    return MovieDataModel(
      streamId: json['stream_id'] ?? 0,
      name: json['name'] ?? '',
      added: json['added'] ?? '',
      categoryId: json['category_id'] ?? '',
      containerExtension: json['container_extension'] ?? '',
      customSid: json['custom_sid'] ?? '',
      directSource: json['direct_source'] ?? '',
    );
  }
}

//===============================viddeo Info
class VideoInfo {
  final String codecName;
  final String codecLongName;
  final int width;
  final int height;
  final String pixFmt;
  final String displayAspectRatio;
  final String avgFrameRate;

  VideoInfo({
    required this.codecName,
    required this.codecLongName,
    required this.width,
    required this.height,
    required this.pixFmt,
    required this.displayAspectRatio,
    required this.avgFrameRate,
  });

  factory VideoInfo.fromJson(final Map<String, dynamic> json) {
    return VideoInfo(
      codecName: json['codec_name'] ?? '',
      codecLongName: json['codec_long_name'] ?? '',
      width: json['width'] ?? 0,
      height: json['height'] ?? 0,
      pixFmt: json['pix_fmt'] ?? '',
      displayAspectRatio: json['display_aspect_ratio'] ?? '',
      avgFrameRate: json['avg_frame_rate'] ?? '',
    );
  }
}

//=========================audio
class AudioInfo {
  final String codecName;
  final String codecLongName;
  final String sampleRate;
  final int channels;
  final String channelLayout;
  final String language;

  AudioInfo({
    required this.codecName,
    required this.codecLongName,
    required this.sampleRate,
    required this.channels,
    required this.channelLayout,
    required this.language,
  });

  factory AudioInfo.fromJson(final Map<String, dynamic> json) {
    return AudioInfo(
      codecName: json['codec_name'] ?? '',
      codecLongName: json['codec_long_name'] ?? '',
      sampleRate: json['sample_rate'] ?? '',
      channels: json['channels'] ?? 0,
      channelLayout: json['channel_layout'] ?? '',
      language: json['tags']?['language'] ?? '',
    );
  }
}
