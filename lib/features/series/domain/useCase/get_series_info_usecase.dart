import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';

class GetSeriesInfoUsecase {
  final SeriesReposatory repo;

  GetSeriesInfoUsecase({required this.repo});
  Future<Either<Failure, SeriesDetilsEntity>> call({
    required final String seriesId,
  }) async {
    return await repo.getSeriesSetils(seriesId: seriesId);
  }
}
