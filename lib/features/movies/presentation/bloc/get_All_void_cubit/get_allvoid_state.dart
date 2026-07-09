part of 'get_allvoid_cubit.dart';

sealed class GetAllvoidState extends Equatable {
  const GetAllvoidState();

  @override
  List<Object> get props => [];
}

final class GetAllvoidInitial extends GetAllvoidState {}

final class GetAllVoidLodingState extends GetAllvoidState {}

final class GetAllvoidLoadedState extends GetAllvoidState {
  final List<MovieEntitiy> movies;
  final List<MovieEntitiy> lastmodifi;

  const GetAllvoidLoadedState({required this.movies, required this.lastmodifi});
  @override
  List<Object> get props => [movies, lastmodifi];
}

final class GetAllvoidfailyreState extends GetAllvoidState {
  final String message;

  const GetAllvoidfailyreState({required this.message});
  @override
  List<Object> get props => [message];
}
