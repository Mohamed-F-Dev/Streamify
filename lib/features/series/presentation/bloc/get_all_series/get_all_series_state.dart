part of 'get_all_series_cubit.dart';

sealed class GetAllSeriesState extends Equatable {
  const GetAllSeriesState();

  @override
  List<Object> get props => [];
}

final class GetAllSeriesInitial extends GetAllSeriesState {}

final class GetAllSeriesLoding extends GetAllSeriesState {}

final class GetAllSeriesloaded extends GetAllSeriesState {
  final List<SeriesEntity> series;
  final List<SeriesEntity> lastmodifi;

  const GetAllSeriesloaded({required this.series, required this.lastmodifi});
  @override
  List<Object> get props => [series, lastmodifi];
}

final class GetAllSeriesfailure extends GetAllSeriesState {
  final String message;
  const GetAllSeriesfailure(this.message);
  @override
  List<Object> get props => [message];
}
