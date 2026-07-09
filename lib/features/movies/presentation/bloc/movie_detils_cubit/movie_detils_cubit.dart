import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_detils_entity.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_movie_detils_use_case.dart';

part 'movie_detils_state.dart';

class MovieDetilsCubit extends Cubit<MovieDetilsState> {
  final GetMovieDetilsUseCase getMovieDetilsUseCase;
  MovieDetilsCubit(this.getMovieDetilsUseCase) : super(MovieDetilsInitial());

  Future<void> fatchDetilsMovie(final int streamId) async {
    emit(MovieDetilsLodingState());
    final res = await getMovieDetilsUseCase.call(streamId);
    res.fold(
      (final failure) => isClosed
          ? null
          : emit(MovieDetilsFailureState(message: failure.messige)),
      (final movieDetils) => isClosed
          ? null
          : emit(MovieDetilsLoadedState(movieDetils: movieDetils)),
    );
  }
}
