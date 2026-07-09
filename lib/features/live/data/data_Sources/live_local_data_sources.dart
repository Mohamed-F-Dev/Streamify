import 'package:hive_flutter/adapters.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';

abstract class LiveLocalDataSources {
  Future<List<LiveEntitiy>> getallLive();
  Future<void> clear();
  Future<void> update(final List<LiveEntitiy> data);
  Future<List<LiveEntitiy>> get getDataSearch;
}

class LiveLocalDataSourcesImpl implements LiveLocalDataSources {
  final Box _box;

  LiveLocalDataSourcesImpl({required final Box box}) : _box = box;

  @override
  Future<void> clear() async {
    await _box.clear();
  }

  @override
  Future<List<LiveEntitiy>> getallLive() async {
    final data = _box.get(AppStrings.keylive);
    if (data is List) {
      return data.cast<LiveEntitiy>();
    } else {
      return <LiveEntitiy>[];
    }
  }

  static Future<void> getallLivesCase() async {}
  @override
  Future<void> update(final List<LiveEntitiy> data) async {
    await _box.put(AppStrings.keylive, data);
  }

  @override
  Future<List<LiveEntitiy>> get getDataSearch async {
    final data = _box.get(AppStrings.keylive);
    if (data is List) {
      return data.cast<LiveEntitiy>();
    } else {
      return <LiveEntitiy>[];
    }
  }
}
