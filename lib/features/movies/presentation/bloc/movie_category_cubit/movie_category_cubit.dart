import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/constant/movies_category.dart';
import 'package:nova_flix/features/movies/data/model/movie_category.dart';
import 'package:nova_flix/features/movies/domain/usecase/get_category_movies_usecase.dart';

part 'movie_category_state.dart';

class MovieCategoryCubit extends Cubit<MovieCategoryState> {
  final GetCategoryMoviesUsecase getCategoryMoviesUsecase;

  MovieCategoryCubit(this.getCategoryMoviesUsecase)
    : super(MovieCategoryInitial()) {
    getCategory();
  }

  Future<void> getCategory() async {
    emit(MovieCategoryLoding());

    final res = await getCategoryMoviesUsecase.call();

    res.fold(
      (final failure) {
        if (!isClosed) {
          emit(MovieCategoryFailure(messige: failure.messige));
        }
      },
      (final categories) {
        /// هنا الماب النهائية اللي فيها كل حاجة
        final Map<String, Map<String, List<MovieCategoryModel>>> categorized =
            {};

        for (var mainCategory in moviesCategoryMap.keys) {
          /// بنجهز الماب الفرعية الخاصة بكل قسم رئيسي
          final Map<String, List<MovieCategoryModel>> subMap = {};

          for (var subCategory in moviesCategoryMap[mainCategory]!) {
            /// لكل تصنيف فرعي بنفلتر الليسته
            final filtered = categories.where((final c) {
              final name = c.categoryName.toLowerCase();

              switch (subCategory) {
                case "New":
                  return RegExp(r'202[0-5]').hasMatch(name);
                case "Old":
                  return RegExp(r'19\d{2}|20(0\d|1\d)').hasMatch(name);
                case "Arabic":
                  return name.contains("arabic") ||
                      name.contains("عربي") ||
                      name.contains("عربى");
                case "Foreign / Asian":
                  return name.contains("foreign") ||
                      name.contains("asian") ||
                      name.contains("turkey");
                case "Streaming / Mixed":
                  return name.contains("netflix") || name.contains("مسلسل");
                case "Kids Movies":
                  return name.contains("kids") ||
                      name.contains("مدبلج") ||
                      name.contains("مترجم");
                case "Entertainment":
                  return name.contains("concert") ||
                      name.contains("wrestling") ||
                      name.contains("stand up");
                case "Religious / Educational":
                  return name.contains("الشيخ") ||
                      name.contains("educational") ||
                      name.contains("religious");
                case "Theatre / Shows":
                  return name.contains("مسرح") ||
                      name.contains("theatre") ||
                      name.contains("shows");
                case "Sports":
                  return name.contains("sports") || name.contains("event");
                default:
                  return false;
              }
            }).toList();

            /// نحط النتيجة في الماب الفرعية
            subMap[subCategory] = filtered;
          }

          /// نربط الماب الفرعية بالقسم الرئيسي
          categorized[mainCategory] = subMap;
        }
        if (!isClosed) {
          emit(
            MovieCategoryLoaded(
              allCategories: categories,
              categorizedMovies: categorized,
            ),
          );
        }
      },
    );
  }
}
