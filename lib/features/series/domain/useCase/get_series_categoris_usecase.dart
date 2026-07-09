import 'package:dartz/dartz.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';

import '../../../../core/errors/failure.dart';
import '../../data/model/series_category_model.dart';

class GetSeriesCategorisUsecase {
  final SeriesReposatory repo;

  GetSeriesCategorisUsecase({required this.repo});
  Future<Either<Failure, List<SeriesCategoryModel>>> call() async {
    return await repo.getallcategory();
  }
}
