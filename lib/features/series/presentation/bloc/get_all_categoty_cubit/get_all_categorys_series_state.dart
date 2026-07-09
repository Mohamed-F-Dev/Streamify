part of 'get_all_categorys_series_cubit.dart';

sealed class GetAllCategorysSeriesState extends Equatable {
  const GetAllCategorysSeriesState();

  @override
  List<Object> get props => [];
}

final class GetAllCategorysSeriesInitial extends GetAllCategorysSeriesState {}

final class GetAllCategorysSeriesLoding extends GetAllCategorysSeriesState {}

final class GetAllCategorysSeriesLoaded extends GetAllCategorysSeriesState {
  final Map<String, List<SeriesCategoryModel>> group;
  const GetAllCategorysSeriesLoaded({required this.group});
  @override
  List<Object> get props => [group];
}

final class GetAllCategorysSeriesFailure extends GetAllCategorysSeriesState {
  final String message;
  const GetAllCategorysSeriesFailure(this.message);
  @override
  List<Object> get props => [message];
}
