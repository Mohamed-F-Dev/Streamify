import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/movies/domain/repo/movis_reposatory.dart';

class GetMoviesUsecase {
  final MovisReposatory movesRepo;

  GetMoviesUsecase({required this.movesRepo});
  Future<Either<Failure, List<MovieEntitiy>>> cal(
    final String categoryId,
  ) async {
    return movesRepo.getmovies(categoryId);
  }
}
