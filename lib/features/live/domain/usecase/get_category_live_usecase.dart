import 'package:dartz/dartz.dart';
import 'package:nova_flix/features/live/domain/repo/live_reposatory.dart';

import '../../../../core/errors/failure.dart';
import '../../data/model/category_live_model.dart';

class GetCategoryLiveUsecase {
  final LiveReposatory repo;

  GetCategoryLiveUsecase({required this.repo});

  Future<Either<Failure, Map<String, List<CategoryLiveModel>>>> call() async {
    return await repo.getCategory();
  }
}
