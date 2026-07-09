class SeriesDetilsEntity {
  final List<SubSeasonsEntity> seasons;
  final SubinfoEntitiy info;
  final Map<String, List<SubEpisodeEntity>> episodes;

  SeriesDetilsEntity({
    required this.seasons,
    required this.info,
    required this.episodes,
  });
}

class SubSeasonsEntity {
  final int id;
  final String name;
  final double voteAverage;
  final String cover;
  final int eposideCount;
  SubSeasonsEntity({
    required this.id,
    required this.name,
    required this.voteAverage,
    required this.cover,
    required this.eposideCount,
  });
}

class SubinfoEntitiy {
  final String name;
  final String cover;
  final String plot;
  final String cast;
  final String director;
  final String genre;
  final String rating;
  final int ratingbased;
  final String youtubeTrailer;
  final String episodeRunTime;
  final String date;

  SubinfoEntitiy({
    required this.date,
    required this.name,
    required this.cover,
    required this.plot,
    required this.cast,
    required this.director,
    required this.genre,
    required this.rating,
    required this.ratingbased,
    required this.youtubeTrailer,
    required this.episodeRunTime,
  });
}

class SubEpisodeEntity {
  final String id;
  final String title;
  final String containerExtention;
  final SubinfoEntitiyepisodes info;

  SubEpisodeEntity({
    required this.id,
    required this.title,
    required this.containerExtention,
    required this.info,
  });
}

class SubinfoEntitiyepisodes {
  final String tmdbId;
  final String plot;
  final String duration;
  final String image;
  final double rating;
  final String season;

  SubinfoEntitiyepisodes({
    required this.tmdbId,
    required this.plot,
    required this.duration,
    required this.image,
    required this.rating,
    required this.season,
  });
}
