part of 'movie_detils_cubit.dart';

sealed class MovieDetilsState extends Equatable {
  const MovieDetilsState();

  @override
  List<Object> get props => [];
}

final class MovieDetilsInitial extends MovieDetilsState {}

final class MovieDetilsLodingState extends MovieDetilsState {}

final class MovieDetilsLoadedState extends MovieDetilsState {
  final MovieDetilsEntity movieDetils;

  const MovieDetilsLoadedState({required this.movieDetils});
  @override
  List<Object> get props => [movieDetils];
}

final class MovieDetilsFailureState extends MovieDetilsState {
  final String message;

  const MovieDetilsFailureState({required this.message});
  @override
  List<Object> get props => [message];
}
