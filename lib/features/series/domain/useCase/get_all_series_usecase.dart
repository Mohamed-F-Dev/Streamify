import 'package:dartz/dartz.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';

import '../../../../core/errors/failure.dart';
import '../Entity/seires_entity.dart';

class GetAllSeriesUsecase {
  final SeriesReposatory seriesRepo;

  GetAllSeriesUsecase({required this.seriesRepo});
  Future<Either<Failure, Map<String, List<SeriesEntity>>>> call({
    required final int skip,
    required final int limit,
  }) async {
    return await seriesRepo.getallSeries(skip: skip, limit: limit);
  }
}
