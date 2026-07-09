import 'package:dartz/dartz.dart';
import 'package:nova_flix/features/live/domain/repo/live_reposatory.dart';

import '../../../../core/errors/failure.dart';
import '../entity/live_entitiy.dart';

class GetLiveByCateUsecase {
  final LiveReposatory repo;

  GetLiveByCateUsecase({required this.repo});
  Future<Either<Failure, Map<String, List<LiveEntitiy>>>> call({
    required final List<String> catedoriesId,
  }) {
    return repo.getlivebyCategory(catedoriesId: catedoriesId);
  }
}
