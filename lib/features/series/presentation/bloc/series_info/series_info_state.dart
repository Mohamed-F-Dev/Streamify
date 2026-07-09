part of 'series_info_cubit.dart';

sealed class SeriesInfoState extends Equatable {
  const SeriesInfoState();

  @override
  List<Object> get props => [];
}

final class SeriesInfoInitial extends SeriesInfoState {}

final class SeriesInfoLodingState extends SeriesInfoState {}

final class SeriesInfoFailure extends SeriesInfoState {
  final String message;

  const SeriesInfoFailure({required this.message});
  @override
  List<Object> get props => [message];
}

final class SeriesInfoLodaed extends SeriesInfoState {
  final SeriesDetilsEntity seriesInfo;

  const SeriesInfoLodaed({required this.seriesInfo});
  @override
  List<Object> get props => [seriesInfo];
}
