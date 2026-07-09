import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/live/data/data_Sources/live_local_data_sources.dart';
import 'package:nova_flix/features/live/data/data_Sources/live_remote_data_datasources.dart';
import 'package:nova_flix/features/live/data/repo_impl/live_reposatory_impl.dart';
import 'package:nova_flix/features/live/domain/entity/live_entitiy.dart';
import 'package:nova_flix/features/live/domain/repo/live_reposatory.dart';
import 'package:nova_flix/features/live/domain/usecase/get_all_lives_usecase.dart';
import 'package:nova_flix/features/live/domain/usecase/get_category_live_usecase.dart';
import 'package:nova_flix/features/live/domain/usecase/get_live_by_cate_usecase.dart';
import 'package:nova_flix/features/live/presentation/bloc/category_Live_cubit/categorylive_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/get_all_live_cubit/get_all_lives_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/getlive_by_categories/live_by_category_cubit.dart';

Future<void> injectLive(final GetIt sl) async {
  //hive
  Hive.registerAdapter(LiveEntitiyAdapter());
  final box = await Hive.openBox("live");

  // data sources
  sl.registerLazySingleton<LiveLocalDataSources>(
    () => LiveLocalDataSourcesImpl(box: box),
  );
  sl.registerLazySingleton<LiveRemoteDataDatasources>(
    () => LiveRemoteDataDatasourcesImpl(apiConsumer: sl<ApiConsumer>()),
  );

  //repo
  sl.registerLazySingleton<LiveReposatory>(
    () => LiveReposatoryImpl(
      remote: sl<LiveRemoteDataDatasources>(),
      local: sl<LiveLocalDataSources>(),
    ),
  );

  //usecase
  sl.registerLazySingleton<GetAllLivesUsecase>(
    () => GetAllLivesUsecase(repo: sl<LiveReposatory>()),
  );
  sl.registerLazySingleton<GetCategoryLiveUsecase>(
    () => GetCategoryLiveUsecase(repo: sl<LiveReposatory>()),
  );
  sl.registerLazySingleton<GetLiveByCateUsecase>(
    () => GetLiveByCateUsecase(repo: sl<LiveReposatory>()),
  );

  //cubit
  sl.registerCachedFactory<GetAllLivesCubit>(
    () => GetAllLivesCubit(sl<GetAllLivesUsecase>()),
  );
  sl.registerFactory<CategoryliveCubit>(
    () => CategoryliveCubit(sl<GetCategoryLiveUsecase>()),
  );
  sl.registerFactory<LiveByCategoryCubit>(
    () => LiveByCategoryCubit(sl<GetLiveByCateUsecase>()),
  );
}
