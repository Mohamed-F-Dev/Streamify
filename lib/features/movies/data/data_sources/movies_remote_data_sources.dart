import 'package:dio/dio.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/features/movies/data/model/movie_category.dart';
import 'package:nova_flix/features/movies/data/model/movie_detils_model.dart';
import 'package:nova_flix/features/movies/data/model/movie_model.dart';

abstract class MoviesRemoteDataSources {
  Future<List<MovieCategoryModel>> getCategory();
  Future<List<MovieModel>> getmovies(final String categoryId);
  Future<MovieDetilsModel> gatMovieDetils(final int striemId);
  Future<List<MovieModel>> getAllmovies();
}

class MoviesRemoteDataSourcesImpl implements MoviesRemoteDataSources {
  //=========================get Category  movies
  ApiConsumer apiConsumer;
  MoviesRemoteDataSourcesImpl(this.apiConsumer);
  @override
  Future<List<MovieCategoryModel>> getCategory() async {
    final Response response = await apiConsumer.get(
      ApiConstant.getVODcategories,
    );
    final List<MovieCategoryModel> data = (response.data as List)
        .map((final e) => MovieCategoryModel.fromJson(e))
        .toList();

    return data;
  }

  @override
  Future<List<MovieModel>> getmovies(final String categoryId) async {
    final Response response = await apiConsumer.get(
      ApiConstant.getAllVOD,
      queryParameters: {"category_id": categoryId},
    );
    // ignore: prefer_final_locals
    List<MovieModel> movies = (response.data as List)
        .map((final e) => MovieModel.fromJson(e))
        .toList();
    return movies;
  }

  @override
  Future<MovieDetilsModel> gatMovieDetils(final int striemId) async {
    final Response response = await apiConsumer.get(
      ApiConstant.getMovieDeils,
      queryParameters: {"vod_id": striemId},
    );
    return MovieDetilsModel.fromjson(response.data);
  }

  @override
  Future<List<MovieModel>> getAllmovies() async {
    final Response response = await apiConsumer.get(ApiConstant.getAllVOD);
    return (response.data as List)
        .map((final e) => MovieModel.fromJson(e))
        .toList();
  }
}
