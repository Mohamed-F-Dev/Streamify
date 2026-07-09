import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/domain/repo/live_reposatory.dart';

class GetAllLivesUsecase {
  final LiveReposatory repo;

  GetAllLivesUsecase({required this.repo});
  Future<Either<Failure, List<LiveEntitiy>>> call({
    required final int skip,
    required final int limit,
  }) async {
    return await repo.getallLive(limit: limit, skip: skip);
  }
}
