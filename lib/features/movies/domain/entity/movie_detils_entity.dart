class MovieDetilsEntity {
  final InfoEntity? info;
  final MovieDataEntitiy? movieData;

  MovieDetilsEntity({required this.info, required this.movieData});
}

class InfoEntity {
  final String tmdbId;
  final String name;
  final String description;
  final String coverBig;
  final String movieImage;
  final String tmdbUrl;
  final String youtubeTrailer;
  final double rating;
  final String releasedate;
  final String duration;
  final String country;
  final String director;
  final String cast;
  final String genre;
  const InfoEntity({
    required this.tmdbId,
    required this.name,
    required this.description,
    required this.coverBig,
    required this.movieImage,
    required this.tmdbUrl,
    required this.youtubeTrailer,
    required this.rating,
    required this.releasedate,
    required this.duration,
    required this.country,
    required this.director,
    required this.cast,
    required this.genre,
  });
}

class MovieDataEntitiy {
  final int streamId;
  final String categoryId;
  final String containerExtension;
  final String name;

  MovieDataEntitiy({
    required this.name,
    required this.streamId,
    required this.categoryId,
    required this.containerExtension,
  });
}
