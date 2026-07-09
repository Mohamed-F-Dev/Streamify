import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_detils_entity.dart';
import '../../data/model/movie_category.dart';
import '../entity/movie_entitiy.dart';

abstract class MovisReposatory {
  Future<Either<Failure, List<MovieCategoryModel>>> fatchCayegory();
  Future<Either<Failure, List<MovieEntitiy>>> getmovies(
    final String categoryId,
  );
  Future<Either<Failure, MovieDetilsEntity>> getmoviedetils(final int streimId);
  Future<Either<Failure, Map<String, List<MovieEntitiy>>>> getAllmovies({
    required final int limit,
    required final int skip,
  });
}
