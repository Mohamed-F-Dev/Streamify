import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entity/movie_detils_entity.dart';
import '../repo/movis_reposatory.dart';

class GetMovieDetilsUseCase {
  final MovisReposatory moviesrepo;

  GetMovieDetilsUseCase({required this.moviesrepo});
  Future<Either<Failure, MovieDetilsEntity>> call(final int striemId) async {
    return await moviesrepo.getmoviedetils(striemId);
  }
}
