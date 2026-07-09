import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/series/data/model/series_category_model.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';

abstract class SeriesReposatory {
  Future<Either<Failure, Map<String, List<SeriesEntity>>>> getallSeries({
    required final int skip,
    required final int limit,
  });
  Future<Either<Failure, List<SeriesCategoryModel>>> getallcategory();
  Future<Either<Failure, List<SeriesEntity>>> getSeries({
    required final String categoryId,
  });
  Future<Either<Failure, SeriesDetilsEntity>> getSeriesSetils({
    required final String seriesId,
  });
}
