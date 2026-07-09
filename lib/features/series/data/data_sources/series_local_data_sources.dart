import 'package:hive/hive.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';

abstract class SeriesLocalDataSources {
  Future<void> saveSeries(final List<SeriesEntity> seriesentitiy);
  Future<List<SeriesEntity>> getAllSerise();
  Future<void> clear();
  Future<List<SeriesEntity>> lastModifi();
  Future<void> updateModifi(final List<SeriesEntity> seriesModifi);
}

class SeriesLocalDataSourcesImpl extends SeriesLocalDataSources {
  final Box box;

  SeriesLocalDataSourcesImpl({required this.box});
  static const String serieskey = "series";
  @override
  Future<List<SeriesEntity>> getAllSerise() async {
    final localdata = await box.get(serieskey, defaultValue: []);

    if (localdata is List) {
      return localdata.cast<SeriesEntity>();
    } else {
      return <SeriesEntity>[];
    }
  }

  static Future<List<SeriesEntity>> getAllSeriesCache() async {
    if (!Hive.isBoxOpen('seriess')) {
      await Hive.openBox('seriess');
    }
    final box = Hive.box('seriess');
    final localData = box.get(serieskey, defaultValue: []);
    if (localData is List) {
      return localData.cast<SeriesEntity>();
    } else {
      return <SeriesEntity>[];
    }
  }

  @override
  Future<void> saveSeries(final List<SeriesEntity> seriesentitiy) async {
    await box.put(serieskey, seriesentitiy);
  }

  @override
  Future<void> clear() async {
    await box.clear();
  }

  @override
  Future<List<SeriesEntity>> lastModifi() async {
    final lastmodifi = box.get(AppStrings.lastmodifi);
    if (lastmodifi is List) {
      return lastmodifi.cast<SeriesEntity>();
    } else {
      return <SeriesEntity>[];
    }
  }

  @override
  Future<void> updateModifi(final List<SeriesEntity> seriesmodifi) async {
    await box.put(AppStrings.lastmodifi, seriesmodifi);
  }
}
