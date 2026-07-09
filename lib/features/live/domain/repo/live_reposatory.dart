import 'package:dartz/dartz.dart';
import 'package:nova_flix/core/errors/failure.dart';
import 'package:nova_flix/features/live/data/model/category_live_model.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';

abstract class LiveReposatory {
  Future<Either<Failure, List<LiveEntitiy>>> getallLive({
    required final int limit,
    required final int skip,
  });

  Future<Either<Failure, Map<String, List<CategoryLiveModel>>>> getCategory();
  Future<Either<Failure, Map<String, List<LiveEntitiy>>>> getlivebyCategory({
    required final List<String> catedoriesId,
  });
}
