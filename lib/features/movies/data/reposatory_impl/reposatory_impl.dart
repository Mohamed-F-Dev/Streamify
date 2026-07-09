import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/core/errors/server_excption.dart';
import 'package:nova_flix/core/helper/class/internet.dart';
import 'package:nova_flix/core/isolate/isolate.dart';
import 'package:nova_flix/features/movies/data/data_sources/movie_local_data_sources.dart';
import 'package:nova_flix/features/movies/data/data_sources/movies_remote_data_sources.dart';
import 'package:nova_flix/features/movies/data/model/movie_category.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_detils_entity.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/movies/domain/repo/movis_reposatory.dart';

class MoviesReposatoryImpl implements MovisReposatory {
  final MoviesRemoteDataSources remote;
  final MovieLocalDataSources local;
  MoviesReposatoryImpl({required this.remote, required this.local});
  @override
  Future<Either<Failure, List<MovieCategoryModel>>> fatchCayegory() async {
    if (!await InternetConnection.instance.checkInternet()) {
      return left(Failure(AppStrings.nowInternete));
    }
    try {
      return right(await remote.getCategory());
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MovieEntitiy>>> getmovies(
    final String categoryId,
  ) async {
    if (!await InternetConnection.instance.checkInternet()) {
      return left(Failure(AppStrings.nowInternete));
    }

    try {
      final localdata = await local.getAllvod();
      if (localdata.isNotEmpty) {
        final data = localdata
            .where((final element) => element.categoryId == categoryId)
            .toList();
        return right(data);
      }
      return right(await remote.getmovies(categoryId));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MovieDetilsEntity>> getmoviedetils(
    final int streimId,
  ) async {
    if (!await InternetConnection.instance.checkInternet()) {
      return left(Failure(AppStrings.nowInternete));
    }

    try {
      return right(await remote.gatMovieDetils(streimId));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, List<MovieEntitiy>>>> getAllmovies({
    required final int limit,
    required final int skip,
  }) async {
    if (!await InternetConnection.instance.checkInternet()) {
      return left(Failure(AppStrings.nowInternete));
    }

    try {
      if (skip == 0) {
        final localdata = await local.getAllvod();
        if (localdata.isNotEmpty) {
          final page = localdata.skip(skip).take(limit).toList();
          final last10 = await compute(processlastmMovi, localdata);
          updateMovie(locladata: localdata);
          return right({
            AppStrings.keymovie: page,
            AppStrings.lastmodimovie: last10,
          });
        } else {
          final remotedata = await remote.getAllmovies();

          final sorted = await compute(processMovies, remotedata);
          local.update(newdata: sorted);
          final page = sorted.skip(skip).take(limit).toList();
          final last10 = await compute(processlastmMovi, remotedata);
          return right({
            AppStrings.keymovie: page,
            AppStrings.lastmodimovie: last10,
          });
        }
      } else {
        final localdata = await local.getAllvod();
        if (localdata.isNotEmpty && localdata.length >= skip) {
          final page = localdata.skip(skip).take(limit).toList();
          return right({
            AppStrings.keymovie: page,
            AppStrings.lastmodimovie: [],
          });
        } else {
          return right({});
        }
      }
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<void> updateMovie({
    required final List<MovieEntitiy> locladata,
  }) async {
    try {
      final remotedata = await remote.getAllmovies();
      if (locladata.length != remotedata.length ||
          locladata.isEmpty ||
          locladata.first.name != remotedata.first.name ||
          locladata.last.name != remotedata.last.name) {
        await local.clear();
        final sorted = await compute(processMovies, remotedata);
        local.update(newdata: sorted);
      }
    } on Exception catch (_) {
      await local.clear();
    }
  }
}
