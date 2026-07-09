import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_usecase.dart';

part 'get_series_cubit_state.dart';

class GetSeriesCubit extends Cubit<GetSeriesState> {
  final GetSeriesUsecase getSeriesUsecase;
  GetSeriesCubit(this.getSeriesUsecase) : super(GetSeriestInitial());

  Future<void> getSeriesByCategory({required final String categoryId}) async {
    emit(GetSeriesLoding());
    final res = await getSeriesUsecase.call(categoryId: categoryId);
    res.fold(
      (final failure) => {
        if (!isClosed) {emit(GetSeriesFailure(message: failure.messige))},
      },
      (final series) {
        if (!isClosed) {
          emit(GetSeriesLoaded(series: series));
        }
      },
    );
  }
}
