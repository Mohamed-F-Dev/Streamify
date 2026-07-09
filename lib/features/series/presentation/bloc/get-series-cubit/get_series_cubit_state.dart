part of 'get_series_cubit_cubit.dart';

sealed class GetSeriesState extends Equatable {
  const GetSeriesState();

  @override
  List<Object> get props => [];
}

final class GetSeriestInitial extends GetSeriesState {}

final class GetSeriesLoding extends GetSeriesState {}

final class GetSeriesLoaded extends GetSeriesState {
  final List<SeriesEntity> series;
  const GetSeriesLoaded({required this.series});
  @override
  List<Object> get props => [series];
}

final class GetSeriesFailure extends GetSeriesState {
  final String message;

  const GetSeriesFailure({required this.message});
  @override
  List<Object> get props => [message];
}
