import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/movies/data/data_sources/movie_local_data_sources.dart';
import 'package:nova_flix/features/movies/data/data_sources/movies_remote_data_sources.dart';
import 'package:nova_flix/features/movies/data/reposatory_impl/reposatory_impl.dart';
import 'package:nova_flix/features/movies/domain/entity/movie_entitiy.dart';
import 'package:nova_flix/features/movies/domain/repo/movis_reposatory.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_all_void_usecase.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_category_movies_usecase.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_movie_detils_use_case.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_movies_usecase.dart';
import 'package:nova_flix/features/movies/presentation/bloc/get_All_void_cubit/get_allvoid_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_category_cubit/movie_category_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_detils_cubit/movie_detils_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movies_cubit/get_movies_cubit.dart';

Future<void> injectMovies(final GetIt sl) async {
  Hive.registerAdapter(MovieEntitiyAdapter());
  final box = await Hive.openBox("movies");

  //data Sources
  sl.registerLazySingleton<MoviesRemoteDataSources>(
    () => MoviesRemoteDataSourcesImpl(sl<ApiConsumer>()),
  );
  sl.registerLazySingleton<MovieLocalDataSources>(
    () => MovieLocalDataSourcesImpl(box: box),
  );

  //repo
  sl.registerLazySingleton<MovisReposatory>(
    () => MoviesReposatoryImpl(
      remote: sl<MoviesRemoteDataSources>(),
      local: sl<MovieLocalDataSources>(),
    ),
  );
  //usecase
  sl.registerLazySingleton<GetCategoryMoviesUsecase>(
    () => GetCategoryMoviesUsecase(movisReposatory: sl<MovisReposatory>()),
  );

  sl.registerLazySingleton<GetMoviesUsecase>(
    () => GetMoviesUsecase(movesRepo: sl<MovisReposatory>()),
  );
  sl.registerLazySingleton<GetMovieDetilsUseCase>(
    () => GetMovieDetilsUseCase(moviesrepo: sl<MovisReposatory>()),
  );
  sl.registerLazySingleton<GetAllVoidUsecase>(
    () => GetAllVoidUsecase(repo: sl<MovisReposatory>()),
  );

  //cubit
  sl.registerFactory<MovieCategoryCubit>(
    () => MovieCategoryCubit(sl<GetCategoryMoviesUsecase>()),
  );
  sl.registerFactory<GetMoviesCubit>(
    () => GetMoviesCubit(sl<GetMoviesUsecase>()),
  );
  sl.registerFactory<MovieDetilsCubit>(
    () => MovieDetilsCubit(sl<GetMovieDetilsUseCase>()),
  );
  sl.registerFactory<GetAllvoidCubit>(
    () => GetAllvoidCubit(sl<GetAllVoidUsecase>()),
  );
}
