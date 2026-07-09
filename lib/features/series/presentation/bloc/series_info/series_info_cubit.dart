import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/series/domain/Entity/series_detils_entity.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_info_usecase.dart';

part 'series_info_state.dart';

class SeriesInfoCubit extends Cubit<SeriesInfoState> {
  final GetSeriesInfoUsecase getSeriesInfoUsecase;

  SeriesInfoCubit(this.getSeriesInfoUsecase) : super(SeriesInfoInitial());
  Future<void> getSeriesInfo({required final String seriesId}) async {
    emit(SeriesInfoLodingState());
    final res = await getSeriesInfoUsecase.call(seriesId: seriesId);
    res.fold(
      (final failure) {
        if (!isClosed) {
          emit(SeriesInfoFailure(message: failure.messige));
        }
      },
      (final seriesinfo) {
        if (!isClosed) {
          emit(SeriesInfoLodaed(seriesInfo: seriesinfo));
        }
      },
    );
  }
}
