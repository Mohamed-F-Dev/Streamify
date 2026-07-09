import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_movies_usecase.dart';

part 'get_movies_state.dart';

class GetMoviesCubit extends Cubit<GetMoviesState> {
  final GetMoviesUsecase getMoviesUsecase;
  GetMoviesCubit(this.getMoviesUsecase) : super(GetMoviesInitial());

  Future<void> getMovies(final String CategotyId) async {
    emit(GetMoviesLodingState());
    final res = await getMoviesUsecase.cal(CategotyId);
    res.fold(
      (final failure) {
        if (!isClosed) {
          emit(GetMoviesfailureState(message: failure.messige));
        }
      },
      (final movies) {
        if (!isClosed) {
          emit(GetMoviesloadedState(movies: movies));
        }
      },
    );
  }
}
