import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';

import '../../features/series/data/model/series_category_model.dart';

// ignore: prefer_final_parameters
List<MovieEntitiy> processMovies(List<MovieEntitiy> movies) {
  movies.sort(
    (final a, final b) => (b.rating.toInt()).compareTo(a.rating.toInt()),
  );
  return movies;
}

List<SeriesEntity> processSeries(final List<SeriesEntity> series) {
  series.sort(
    (final a, final b) => (int.parse(b.rating)).compareTo(int.parse(a.rating)),
  );
  return series;
}

Future<Map<String, List<SeriesCategoryModel>>> filterdata(
  final List<SeriesCategoryModel> categories,
) async {
  final Map<String, List<SeriesCategoryModel>> groupedSeriesCategories = {
    "Live / يعرض الآن": [],
    "Streaming": [],
    "Ramadan Specials": [],
    "By Language / Region": [],
    "Genres / Shows": [],
    "Educational / Learning": [],
    "Classic / Old Series": [],
  };

  for (var item in categories) {
    final name = item.categoryName.toLowerCase();

    if (name.contains("يعرض الأن")) {
      groupedSeriesCategories["Live / يعرض الآن"]!.add(item);
    } else if ([
      "watch it",
      "shahid",
      "netfliex",
      "apple tv",
    ].any((final x) => name.contains(x))) {
      groupedSeriesCategories["Streaming"]!.add(item);
    } else if (name.contains("رمضان")) {
      groupedSeriesCategories["Ramadan Specials"]!.add(item);
    } else if ([
      "english",
      "turkey",
      "تركي",
      "korean",
      "arabic",
      "indian",
      "spanish",
    ].any((final x) => name.contains(x))) {
      groupedSeriesCategories["By Language / Region"]!.add(item);
    } else if ([
      "documentary",
      "anime",
      "kids",
      "tv",
      "سلاسل",
      "دينية",
      "الوطن العربي",
    ].any((final x) => name.contains(x))) {
      groupedSeriesCategories["Genres / Shows"]!.add(item);
    } else if ([
      "تعلم",
      "learning",
      "سوا",
      "زكريا",
    ].any((final x) => name.contains(x))) {
      groupedSeriesCategories["Educational / Learning"]!.add(item);
    } else if ([
      "قديم",
      "رمضان زمان",
      "old",
    ].any((final x) => name.contains(x))) {
      groupedSeriesCategories["Classic / Old Series"]!.add(item);
    }
  }

  return groupedSeriesCategories;
}

List<MovieEntitiy> processlastmMovi(final List<MovieEntitiy> movies) {
  movies.sort(
    (final a, final b) => int.parse(b.added).compareTo(int.parse(a.added)),
  );
  return movies.take(10).toList();
}
 
// List<LiveEntitiy> processLiveSorted(final List<LiveEntitiy> lives) { 
//  return lives.sort((a, b) => b.,)
// }