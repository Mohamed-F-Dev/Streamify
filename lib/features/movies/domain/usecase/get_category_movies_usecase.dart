import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/movies/data/model/movie_category.dart';

import '../repo/movis_reposatory.dart';

class GetCategoryMoviesUsecase {
  final MovisReposatory movisReposatory;

  GetCategoryMoviesUsecase({required this.movisReposatory});
  Future<Either<Failure, List<MovieCategoryModel>>> call() async {
    return await movisReposatory.fatchCayegory();
  }
}
