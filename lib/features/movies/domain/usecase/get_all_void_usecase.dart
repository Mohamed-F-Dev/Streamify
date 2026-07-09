import 'package:dartz/dartz.dart';
import 'package:nova_flix/features/movies/domain/repo/movis_reposatory.dart';

import '../../../../core/errors/failure.dart';
import '../entity/movie_entitiy.dart';

class GetAllVoidUsecase {
  final MovisReposatory repo;

  GetAllVoidUsecase({required this.repo});
  Future<Either<Failure, Map<String, List<MovieEntitiy>>>> call({
    required final int limit,
    required final int skip,
  }) {
    return repo.getAllmovies(limit: limit, skip: skip);
  }
}
