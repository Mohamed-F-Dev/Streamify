import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/core/errors/server_excption.dart';
import 'package:nova_flix/core/helper/class/internet.dart';
import 'package:nova_flix/core/isolate/isolate.dart';
import 'package:nova_flix/features/series/data/data_sources/series_local_data_sources.dart';
import 'package:nova_flix/features/series/data/data_sources/series_remote_data_sources.dart';
import 'package:nova_flix/features/series/data/model/series_category_model.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';

class SeriesReposatoryImpl extends SeriesReposatory {
  final SeriesRemoteDataSources remot;
  final SeriesLocalDataSources local;

  SeriesReposatoryImpl({required this.remot, required this.local});
  @override
  Future<Either<Failure, Map<String, List<SeriesEntity>>>> getallSeries({
    required int skip,
    required int limit,
  }) async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      if (skip == 0) {
        final localData = await local.getAllSerise();
        if (localData.isNotEmpty) {
          final page = localData.skip(skip).take(limit).toList();
          _update(localData);
          final List<SeriesEntity> newlist = List.from(localData);
          newlist.sort(
            (a, b) =>
                int.parse(b.lastModified).compareTo(int.parse(a.lastModified)),
          );
          final last10 = newlist.take(10).toList();
          local.updateModifi(last10);
          return right({
            AppStrings.mapSeries: page,
            AppStrings.lastmodifi: last10,
          });
        } else {
          final List<SeriesEntity> allSeries = await remot.getAllSeries();
          final sorted = await compute(processSeries, allSeries);
          final page = sorted.skip(skip).take(limit).toList();
          local.saveSeries(sorted);
          final List<SeriesEntity> newlist = List.from(allSeries);
          newlist.sort(
            (a, b) =>
                int.parse(b.lastModified).compareTo(int.parse(a.lastModified)),
          );
          final last10 = newlist.take(10).toList();
          local.updateModifi(last10);
          return right({
            AppStrings.mapSeries: page,
            AppStrings.lastmodifi: last10,
          });
        }
      } else {
        final data = await local.getAllSerise();
        if (skip >= data.length || data.isEmpty) return right({});
        final page = data.skip(skip).take(limit).toList();
        final last10 = await local.lastModifi();
        return right({
          AppStrings.mapSeries: page,
          AppStrings.lastmodifi: last10,
        });
      }
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<void> _update(List<SeriesEntity> localData) async {
    try {
      final List<SeriesEntity> allSeries = await remot.getAllSeries();

      if (localData.length != allSeries.length ||
          localData.isEmpty ||
          localData.first.name != allSeries.first.name ||
          localData.last.name != allSeries.last.name) {
        final sorted = await compute(processSeries, allSeries);
        await local.clear();
        await local.saveSeries(sorted);
      } else {}
    } catch (_) {
      local.clear();
    }
  }

  @override
  Future<Either<Failure, List<SeriesCategoryModel>>> getallcategory() async {
    try {
      return right(await remot.getallcategory());
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SeriesEntity>>> getSeries({
    required String categoryId,
  }) async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      final localdata = await local.getAllSerise();
      if (localdata.isEmpty) {
        return right(await remot.getSeries(cateogryId: categoryId));
      } else {
        return right(
          localdata
              .where((element) => element.categoryId == categoryId)
              .toList(),
        );
      }
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SeriesDetilsEntity>> getSeriesSetils({
    required String seriesId,
  }) async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      return right(await remot.getDetilsSeries(seriesId: seriesId));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
