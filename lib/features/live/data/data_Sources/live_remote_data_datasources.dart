import 'package:dio/dio.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/live/data/model/category_live_model.dart';
import 'package:nova_flix/features/live/data/model/live_mode.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';

abstract class LiveRemoteDataDatasources {
  Future<List<LiveEntitiy>> getallLive();
  Future<List<CategoryLiveModel>> getallCategories();
}

class LiveRemoteDataDatasourcesImpl implements LiveRemoteDataDatasources {
  final ApiConsumer _apiConsumer;

  LiveRemoteDataDatasourcesImpl({required final ApiConsumer apiConsumer})
    : _apiConsumer = apiConsumer;
  @override
  Future<List<LiveEntitiy>> getallLive() async {
    final Response response = await _apiConsumer.get(ApiConstant.getAllLive);
    final List<dynamic> data = response.data;
    return data.map((final e) => LiveMode.fromjson(e)).toList();
  }

  @override
  Future<List<CategoryLiveModel>> getallCategories() async {
    final Response response = await _apiConsumer.get(
      ApiConstant.getCategoryLive,
    );

    final List<CategoryLiveModel> lives = (response.data as List)
        .map((final category) => CategoryLiveModel.formjson(category))
        .toList();
    return lives;
  }
}
