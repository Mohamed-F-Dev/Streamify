import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';

class GetSeriesUsecase {
  final SeriesReposatory repo;

  GetSeriesUsecase({required this.repo});
  Future<Either<Failure, List<SeriesEntity>>> call({
    required final String categoryId,
  }) async {
    return await repo.getSeries(categoryId: categoryId);
  }
}
