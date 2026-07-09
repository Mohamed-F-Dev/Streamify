import 'package:hive_flutter/adapters.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';

abstract class MovieLocalDataSources {
  Future<List<MovieEntitiy>> getAllvod();
  Future<void> update({required final List<MovieEntitiy> newdata});
  Future<void> clear();
  List<MovieEntitiy> get getDataSearch;
}

class MovieLocalDataSourcesImpl implements MovieLocalDataSources {
  final Box box;

  MovieLocalDataSourcesImpl({required this.box});
  @override
  Future<void> clear() async {
    await box.clear();
  }

  @override
  Future<List<MovieEntitiy>> getAllvod() async {
    final data = await box.get(AppStrings.keymovie);
    if (data is List) {
      return data.cast<MovieEntitiy>();
    } else {
      return <MovieEntitiy>[];
    }
  }

  @override
  List<MovieEntitiy> get getDataSearch {
    final data = box.get(AppStrings.keymovie);
    if (data is List) {
      return data.cast<MovieEntitiy>();
    } else {
      return <MovieEntitiy>[];
    }
  }

  @override
  Future<void> update({required final List<MovieEntitiy> newdata}) async {
    await box.put(AppStrings.keymovie, newdata);
  }
}
