import 'package:dio/dio.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/series/data/model/series_category_model.dart';
import 'package:nova_flix/features/series/data/model/series_detils_model.dart';
import 'package:nova_flix/features/series/data/model/series_mode.dart';
import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';

abstract class SeriesRemoteDataSources {
  Future<List<SeriesModel>> getAllSeries();
  Future<List<SeriesCategoryModel>> getallcategory();
  Future<List<SeriesModel>> getSeries({required final String cateogryId});
  Future<SeriesDetilsEntity> getDetilsSeries({required final String seriesId});
}

class SeriesRemoteDataSourcesImpl extends SeriesRemoteDataSources {
  final ApiConsumer _dioConsumer;

  SeriesRemoteDataSourcesImpl({required final ApiConsumer dioConsumer})
    : _dioConsumer = dioConsumer;
  @override
  Future<List<SeriesModel>> getAllSeries() async {
    final Response respose = await _dioConsumer.get(ApiConstant.getAllSeries);
    return (respose.data as List)
        .map((final e) => SeriesModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<SeriesCategoryModel>> getallcategory() async {
    final Response response = await _dioConsumer.get(
      ApiConstant.getSeriesCategoris,
    );
    return (response.data as List)
        .map((final e) => SeriesCategoryModel.fromjson(e))
        .toList();
  }

  @override
  Future<List<SeriesModel>> getSeries({
    required final String cateogryId,
  }) async {
    final Response respose = await _dioConsumer.get(
      ApiConstant.getAllSeries,
      queryParameters: {"category_id": cateogryId},
    );
    return (respose.data as List)
        .map((final e) => SeriesModel.fromJson(e))
        .toList();
  }

  @override
  Future<SeriesDetilsEntity> getDetilsSeries({
    required final String seriesId,
  }) async {
    final Response response = await _dioConsumer.get(
      ApiConstant.getseriesInfo,
      queryParameters: {"series_id": seriesId},
    );

    return SeriesDetilsModel.formJson(response.data);
  }
}
