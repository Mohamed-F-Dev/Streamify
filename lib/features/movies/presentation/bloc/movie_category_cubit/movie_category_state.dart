part of 'movie_category_cubit.dart';

sealed class MovieCategoryState extends Equatable {
  const MovieCategoryState();

  @override
  List<Object> get props => [];
}

final class MovieCategoryInitial extends MovieCategoryState {}

final class MovieCategoryLoding extends MovieCategoryState {}

final class MovieCategoryLoaded extends MovieCategoryState {
  final List<MovieCategoryModel> allCategories;
  final Map<String, Map<String, List<MovieCategoryModel>>> categorizedMovies;
  const MovieCategoryLoaded({
    required this.categorizedMovies,
    required this.allCategories,
  });
  @override
  List<Object> get props => [categorizedMovies];
}

final class MovieCategoryFailure extends MovieCategoryState {
  final String messige;

  const MovieCategoryFailure({required this.messige});
  @override
  List<Object> get props => [messige];
}
