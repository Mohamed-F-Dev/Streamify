part of 'get_movies_cubit.dart';

sealed class GetMoviesState extends Equatable {
  const GetMoviesState();

  @override
  List<Object> get props => [];
}

final class GetMoviesInitial extends GetMoviesState {}

final class GetMoviesLodingState extends GetMoviesState {}

final class GetMoviesloadedState extends GetMoviesState {
  final List<MovieEntitiy> movies;

  const GetMoviesloadedState({required this.movies});
  @override
  List<Object> get props => [movies];
}

final class GetMoviesfailureState extends GetMoviesState {
  final String message;

  const GetMoviesfailureState({required this.message});

  @override
  List<Object> get props => [message];
}
