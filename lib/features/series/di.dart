import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/series/data/data_sources/series_local_data_sources.dart';
import 'package:nova_flix/features/series/data/data_sources/series_remote_data_sources.dart';
import 'package:nova_flix/features/series/data/repo_impl/series_reposatory_impl.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/features/series/domain/repo/series_reposatory.dart';
import 'package:nova_flix/features/series/domain/useCase/get_all_series_usecase.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_categoris_usecase.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_info_usecase.dart';
import 'package:nova_flix/features/series/domain/useCase/get_series_usecase.dart';
import 'package:nova_flix/features/series/presentation/bloc/get-series-cubit/get_series_cubit_cubit.dart';
import 'package:nova_flix/features/series/presentation/bloc/get_all_series/get_all_series_cubit.dart';
import 'package:nova_flix/features/series/presentation/bloc/get_all_categoty_cubit/get_all_categorys_series_cubit.dart';
import 'package:nova_flix/features/series/presentation/bloc/series_info/series_info_cubit.dart';

Future<void> injectSeries(final GetIt sl) async {
  // hvie

  Hive.registerAdapter(SeriesEntityAdapter());
  final box = await Hive.openBox("seriess");
  //datasources
  sl.registerLazySingleton<SeriesLocalDataSources>(
    () => SeriesLocalDataSourcesImpl(box: box),
  );
  sl.registerLazySingleton<SeriesRemoteDataSources>(
    () => SeriesRemoteDataSourcesImpl(dioConsumer: sl<ApiConsumer>()),
  );
  //                 repo
  sl.registerLazySingleton<SeriesReposatory>(
    () => SeriesReposatoryImpl(
      remot: sl<SeriesRemoteDataSources>(),
      local: sl<SeriesLocalDataSources>(),
    ),
  );

  //       Use Cse

  sl.registerLazySingleton<GetAllSeriesUsecase>(
    () => GetAllSeriesUsecase(seriesRepo: sl<SeriesReposatory>()),
  );
  sl.registerLazySingleton<GetSeriesCategorisUsecase>(
    () => GetSeriesCategorisUsecase(repo: sl<SeriesReposatory>()),
  );
  sl.registerLazySingleton<GetSeriesUsecase>(
    () => GetSeriesUsecase(repo: sl<SeriesReposatory>()),
  );
  sl.registerLazySingleton<GetSeriesInfoUsecase>(
    () => GetSeriesInfoUsecase(repo: sl<SeriesReposatory>()),
  );

  //     cubit
  sl.registerFactory<GetAllSeriesCubit>(
    () => GetAllSeriesCubit(sl<GetAllSeriesUsecase>()),
  );
  sl.registerFactory<GetAllCategorysSeriesCubit>(
    () => GetAllCategorysSeriesCubit(sl<GetSeriesCategorisUsecase>()),
  );
  sl.registerFactory<GetSeriesCubit>(
    () => GetSeriesCubit(sl<GetSeriesUsecase>()),
  );
  sl.registerFactory<SeriesInfoCubit>(
    () => SeriesInfoCubit(sl<GetSeriesInfoUsecase>()),
  );
}
