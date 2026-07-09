import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/useCase/get_all_series_usecase.dart';

part 'get_all_series_state.dart';

class GetAllSeriesCubit extends Cubit<GetAllSeriesState> {
  final GetAllSeriesUsecase getAllSeriesUsecase;
  GetAllSeriesCubit(this.getAllSeriesUsecase) : super(GetAllSeriesInitial()) {
    fatchSeries();
  }
  final int limit = 50;
  int skip = 0;
  List<SeriesEntity> newList = [];
  bool hasmore = true;
  bool isloding = false;

  Future<void> fatchSeries({final bool readMore = false}) async {
    if (readMore && !hasmore) return;
    if (isloding) return;
    if (!readMore) {
      skip = 0;
      newList.clear();
      hasmore = true;
      emit(GetAllSeriesLoding());
    }
    final res = await getAllSeriesUsecase.call(skip: skip, limit: limit);
    res.fold((failure) => emit(GetAllSeriesfailure(failure.messige)), (series) {
      if (series.isEmpty) {
        hasmore = false;
      } else {
        final newseries = series[AppStrings.mapSeries] ?? [];
        final last10 = series[AppStrings.lastmodifi] ?? [];

        newList.addAll(newseries);
        skip += limit;
        emit(
          GetAllSeriesloaded(
            lastmodifi: List.from(last10),
            series: List.from(newList),
          ),
        );
      }
    });
    isloding = false;
  }
}
