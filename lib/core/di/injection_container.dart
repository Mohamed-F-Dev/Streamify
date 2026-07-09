import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/core/api/dio_consumer.dart';
import 'package:nova_flix/features/live/di.dart';
import 'package:nova_flix/features/movies/di.dart';
import 'package:nova_flix/features/series/di.dart';

final sl = GetIt.instance;
Future<void> init() async {
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(Dio()));
  await Hive.initFlutter();
  await injectMovies(sl);
  await injectSeries(sl);
  await injectLive(sl);
}
