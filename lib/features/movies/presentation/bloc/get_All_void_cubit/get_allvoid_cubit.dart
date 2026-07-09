import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nova_flix/core/constant/app_strings.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_all_void_usecase.dart';
part 'get_allvoid_state.dart';

class GetAllvoidCubit extends Cubit<GetAllvoidState> {
  final GetAllVoidUsecase getAllVoidUsecase;
  GetAllvoidCubit(this.getAllVoidUsecase) : super(GetAllvoidInitial()) {
    getAllVoid();
  }
  bool hasMore = true;
  int skip = 0;
  final int limit = 30;
  final List<MovieEntitiy> allMovies = [];
  final List<MovieEntitiy> lastmodifi = [];

  Future<void> getAllVoid({final bool readmore = false}) async {
    if (readmore && !hasMore) {
      return;
    }
    if (!readmore) {
      skip = 0;
      hasMore = true;
      allMovies.clear();
      lastmodifi.clear();
      emit(GetAllVoidLodingState());
    }

    final res = await getAllVoidUsecase.call(limit: limit, skip: skip);
    res.fold((final l) => emit(GetAllvoidfailyreState(message: l.messige)), (
      final movies,
    ) async {
      if (movies.isEmpty) {
        hasMore = false;
      } else {
        final dataMovie = movies[AppStrings.keymovie] ?? [];
        final dataLastmodifi = movies[AppStrings.lastmodimovie] ?? [];
        allMovies.addAll(dataMovie);
        lastmodifi.addAll(dataLastmodifi);
        skip += limit;
        emit(
          GetAllvoidLoadedState(
            lastmodifi: lastmodifi,
            movies: List.from(allMovies),
          ),
        );
      }
    });
  }

  // void _loadBatch() {
  //   if (skip >= allMovies.length && allMovies.isNotEmpty) {
  //     hasMore = false;
  //     return;
  //   }

  //   final end = (skip + limit < allMovies.length)
  //       ? skip + limit
  //       : allMovies.length;
  //   visibleMovies.addAll(allMovies.getRange(skip, end));
  //   skip = end;

  //   emit(GetAllvoidLoadedState(movies: List.from(visibleMovies)));
  // }
}
