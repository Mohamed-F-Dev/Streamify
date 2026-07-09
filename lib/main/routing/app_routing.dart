import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/di/injection_container.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_category_cubit/movie_category_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_detils_cubit/movie_detils_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movies_cubit/get_movies_cubit.dart';
import 'package:nova_flix/features/movies/presentation/screen/movie_category_screen.dart';
import 'package:nova_flix/features/movies/presentation/screen/movie_detils_screen.dart';
import 'package:nova_flix/features/movies/presentation/screen/movies_screen.dart';
import 'package:nova_flix/features/series/presentation/bloc/get-series-cubit/get_series_cubit_cubit.dart';
import 'package:nova_flix/features/series/presentation/bloc/series_info/series_info_cubit.dart';
import 'package:nova_flix/features/series/presentation/screen/Series_category_screen.dart';
import 'package:nova_flix/features/series/presentation/screen/episode_detils_screen.dart';
import 'package:nova_flix/features/series/presentation/screen/series_detils_screen.dart';
import 'package:nova_flix/main/screen/main_screen.dart';

import '../../features/series/domain/Entity/series_detils_entity.dart';

class AppRouting {
  //=============================keyRouting
  //------------movie
  static const String moves = "/movies";
  static const String movieSDetils = "/movideils";
  static const String movieCategoryScreen = "/MovieCategoryScreen";
  //----------------Series
  static const String seriesCategory = "/seriesCategory";
  static const String seriesDetils = "/seriesdetisls";
  static const String episodeDetilsScreen = "/EpisodeDetilsScreen";
  //=============================routingInit
  static Route<dynamic>? onGenerateRoute(final RouteSettings setting) {
    switch (setting.name) {
      case '/':
        return MaterialPageRoute(
          builder: (final context) => const MainScreen(),
        );

      //!------------movie
      case moves:
        {
          final String arg = setting.arguments as String;

          return MaterialPageRoute(
            builder: (final context) => MoviesScreen(categoryid: arg),
          );
        }
      case movieSDetils:
        {
          final arg = setting.arguments as int;
          return MaterialPageRoute(
            builder: (final context) => BlocProvider(
              create: (final context) => sl<MovieDetilsCubit>(),

              child: MovieDetilsScreen(streamId: arg),
            ),
          );
        }
      case movieCategoryScreen:
        {
          final arg = setting.arguments as String;

          return MaterialPageRoute(
            builder: (final context) => MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (final context) => sl<MovieCategoryCubit>(),
                ),
                BlocProvider(create: (final context) => sl<GetMoviesCubit>()),
              ],
              child: MovieCategoryScreen(title: arg),
            ),
          );
        }

      //!----------------Series
      case seriesCategory:
        {
          final arg = setting.arguments as String;
          return MaterialPageRoute(
            builder: (final context) => BlocProvider(
              create: (final context) => sl<GetSeriesCubit>(),
              child: SeriesCategoryScreen(keyCategory: arg),
            ),
          );
        }
      case seriesDetils:
        {
          final argSeries = setting.arguments as String;
          return MaterialPageRoute(
            builder: (final context) => BlocProvider(
              create: (final context) =>
                  sl<SeriesInfoCubit>()..getSeriesInfo(seriesId: argSeries),
              child: SeriesDetilsScreen(seriesId: argSeries),
            ),
          );
        }
      case episodeDetilsScreen:
        {
          final arg = setting.arguments as SubEpisodeEntity;
          return MaterialPageRoute(
            builder: (final context) => EpisodeDetilsScreen(data: arg),
          );
        }

      default:
        return MaterialPageRoute(
          builder: (final context) => const Text("No routing"),
        );
    }
  }
}

class Argcategory {
  final String categoryName;
  final String categoryid;

  Argcategory({required this.categoryName, required this.categoryid});
}
