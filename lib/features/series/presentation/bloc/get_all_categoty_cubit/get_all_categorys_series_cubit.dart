import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_categoris_usecase.dart';
import 'package:nova_flix/features/series/data/model/series_category_model.dart';
import '../../../../../core/isolate/isolate.dart';

part 'get_all_categorys_series_state.dart';

class GetAllCategorysSeriesCubit extends Cubit<GetAllCategorysSeriesState> {
  final GetSeriesCategorisUsecase getSeriesCategorisUsecase;

  GetAllCategorysSeriesCubit(this.getSeriesCategorisUsecase)
    : super(GetAllCategorysSeriesInitial()) {
    getAllCategories();
  }

  Future<void> getAllCategories() async {
    emit(GetAllCategorysSeriesLoding());
    final res = await getSeriesCategorisUsecase.call();

    res.fold(
      (final failure) => emit(GetAllCategorysSeriesFailure(failure.messige)),
      (final categories) async {
        final group = await compute(filterdata, categories);

        emit(GetAllCategorysSeriesLoaded(group: group));
      },
    );
  }
}
