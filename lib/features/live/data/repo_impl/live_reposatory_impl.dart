import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/core/errors/server_excption.dart';
import 'package:nova_flix/core/helper/class/internet.dart';
import 'package:nova_flix/features/live/data/data_Sources/live_local_data_sources.dart';
import 'package:nova_flix/features/live/data/data_Sources/live_remote_data_datasources.dart';
import 'package:nova_flix/features/live/data/model/category_live_model.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/domain/repo/live_reposatory.dart';

class LiveReposatoryImpl implements LiveReposatory {
  final LiveRemoteDataDatasources remote;
  final LiveLocalDataSources local;
  LiveReposatoryImpl({required this.remote, required this.local});

  @override
  Future<Either<Failure, List<LiveEntitiy>>> getallLive({
    required final int limit,
    required final int skip,
  }) async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      if (skip == 0) {
        final localdata = await local.getallLive();
        if (localdata.isNotEmpty) {
          final page = localdata.skip(skip).take(limit).toList();
          ubdate(localdata);
          return right(page);
        } else {
          final remotedata = await remote.getallLive();
          local.update(remotedata);
          final page = remotedata.skip(skip).take(limit).toList();
          return right(page);
        }
      } else {
        final localdata = await local.getallLive();
        if (skip > localdata.length || localdata.isEmpty) {
          return right(<LiveEntitiy>[]);
        } else {
          final page = localdata.skip(skip).take(limit).toList();
          return right(page);
        }
      }
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  Future<void> ubdate(final List<LiveEntitiy> localData) async {
    try {
      final dataRemote = await remote.getallLive();
      if (dataRemote.length != localData.length ||
          dataRemote.last.name != localData.last.name) {
        await local.clear();
        await local.update(dataRemote);
      }
    } on Exception catch (_) {
      local.clear();
    }
  }

  @override
  Future<Either<Failure, Map<String, List<CategoryLiveModel>>>>
  getCategory() async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      final categories = await remote.getallCategories();
      final grouped = await filterCategory(categories);
      return right(grouped);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Map<String, List<LiveEntitiy>>>> getlivebyCategory({
    required final List<String> catedoriesId,
  }) async {
    try {
      if (!await InternetConnection.instance.checkInternet()) {
        return left(Failure(AppStrings.nowInternete));
      }
      final localData = await local.getallLive();
      if (localData.isNotEmpty) {
        final data = await compute(peocessLive, {
          "categories": catedoriesId,
          "alldata": localData,
        });
        return right(data);
      } else {
        final remotedate = await remote.getallLive();
        final data = await compute(peocessLive, {
          "categories": catedoriesId,
          "alldata": remotedate,
        });
        return right(data);
      }
    } on ServerException catch (e) {
      return left(Failure(e.message));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}

Future<Map<String, List<LiveEntitiy>>> peocessLive(
  final Map<String, dynamic> mapdata,
) async {
  final catedoriesId = mapdata["categories"] as List<String>;
  final alldata = mapdata["alldata"] as List<LiveEntitiy>;
  // ignore: prefer_final_locals
  Map<String, List<LiveEntitiy>> grouped = {};
  final data = catedoriesId.toSet();
  for (var live in alldata) {
    if (data.contains(live.categoryId)) {
      grouped.putIfAbsent(live.categoryId, () => []);
      grouped[live.categoryId]!.add(live);
    }
  }
  return grouped;
}

Future<Map<String, List<CategoryLiveModel>>> filterCategory(
  final List<CategoryLiveModel> categories,
) async {
  return <String, List<CategoryLiveModel>>{
    'BeinSport': categories
        .where(
          (final c) =>
              c.categoryName.contains('Bein') ||
              c.categoryName.contains('BEIN'),
        )
        .toList(),
    'Leagues': categories
        .where((final c) => c.categoryName.contains('الدوري'))
        .toList(),
    'Networks': categories
        .where(
          (final c) => [
            'OSN',
            'SHAHID',
            'NETFLIX',
            'Wayak',
            'ENTRTAINMENT',
          ].any((final word) => c.categoryName.toUpperCase().contains(word)),
        )
        .toList(),
    'Movies': categories
        .where(
          (final c) =>
              c.categoryName.contains('CINEMA') ||
              c.categoryName.contains('HBO'),
        )
        .toList(),
    'Kids': categories
        .where((final c) => c.categoryName.toUpperCase().contains('KIDS'))
        .toList(),
    'Music': categories
        .where(
          (final c) =>
              c.categoryName.toUpperCase().contains('MUSIC') ||
              c.categoryName.toUpperCase().contains('RADIO'),
        )
        .toList(),
    'Religion': categories
        .where(
          (final c) =>
              c.categoryName.contains('اسلام') ||
              c.categoryName.contains('مسيح'),
        )
        .toList(),
    'Country': categories
        .where(
          (final c) =>
              [
                'Egypt',
                'مصر',
                'Syria',
                'سوريا',
                'Morocco',
                'المغرب',
                'Tunis',
                'تونس',
                'Algeria',
                'الجزائر',
                'UAE',
                'الامارات',
                'Kuwait',
                'الكويت',
                'Sudan',
                'LEBANON',
                'العراق',
                'Iraq',
                'JORDAN',
                'Libya',
                'PALASTINE',
                'SAUDIA',
                'OMAN',
                'YEMEN',
                'QATAR',
              ].any(
                (final word) =>
                    c.categoryName.toUpperCase().contains(word.toUpperCase()),
              ),
        )
        .toList(),
    'International': categories
        .where(
          (final c) =>
              [
                'Germany',
                'France',
                'Spanish',
                'ITALY',
                'ISRAEL',
                'Africa',
                'Russia',
                'Netherlands',
                'Turkey',
                'INDIAN',
                'USA',
              ].any(
                (final word) =>
                    c.categoryName.toUpperCase().contains(word.toUpperCase()),
              ),
        )
        .toList(),
    'Education': categories
        .where((final c) => c.categoryName.toUpperCase().contains('EDUCATION'))
        .toList(),
    'Other': categories
        .where((final c) => c.categoryName.toUpperCase().contains('SAWA'))
        .toList(),
  };
}
