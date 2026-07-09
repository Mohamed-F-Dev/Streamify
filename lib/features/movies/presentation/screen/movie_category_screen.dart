import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/constant/movies_category.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_category_cubit/movie_category_cubit.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movies_cubit/get_movies_cubit.dart';
import 'package:nova_flix/features/movies/presentation/screen/movies_screen.dart';

class MovieCategoryScreen extends StatefulWidget {
  final String title;
  const MovieCategoryScreen({super.key, required this.title});

  @override
  State<MovieCategoryScreen> createState() => _MovieCategoryScreenState();
}

class _MovieCategoryScreenState extends State<MovieCategoryScreen> {
  late List<String> categories;
  late ValueNotifier<String> currentCategory;
  late ValueNotifier<String> categoryid;

  @override
  void initState() {
    super.initState();
    categoryid = ValueNotifier<String>("");
    categories = moviesCategoryMap[widget.title] ?? [];

    currentCategory = ValueNotifier<String>(
      categories.isNotEmpty ? categories[0] : '',
    );
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: Theme.of(context).textTheme.bodyLarge),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                _buildshowbuttomSheet(context);
              },
              icon: const Icon(Icons.filter_list, size: 25),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: currentCategory,
            builder: (final context, final value, final child) {
              final categoryState = context.watch<MovieCategoryCubit>().state;

              if (categoryState is MovieCategoryLoaded) {
                final categorized =
                    categoryState.categorizedMovies[widget.title];
                final movies = categorized?[value] ?? [];

                if (movies.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<GetMoviesCubit>().getMovies(
                      movies.first.categoryid,
                    );
                    categoryid.value = movies.first.categoryid;
                  });
                }
              }
              return SizedBox(
                height: 80,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(categories.length, (final index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: ChoiceChip(
                          side: const BorderSide(color: Colors.transparent),

                          label: Text(categories[index]),
                          selected: value == categories[index],
                          selectedColor: AppColors.button,
                          backgroundColor: AppColors.button2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12),
                          ),
                          padding: const EdgeInsets.all(5),
                          labelStyle: Theme.of(context).textTheme.labelLarge!
                              .copyWith(
                                color: value == categories[index]
                                    ? Colors.white
                                    : Colors.white60,
                              ),
                          onSelected: (final value) {
                            currentCategory.value = categories[index];
                          },
                        ),
                      );
                    }),
                  ),
                ),
              );
            },
          ),
          BlocConsumer<MovieCategoryCubit, MovieCategoryState>(
            listener: (final context, final state) {
              if (state is MovieCategoryLoaded) {
                final initilcategory =
                    state.categorizedMovies[widget.title]?[currentCategory
                        .value] ??
                    [];
                if (initilcategory.isNotEmpty) {
                  context.read<GetMoviesCubit>().getMovies(
                    initilcategory[0].categoryid,
                  );
                  categoryid.value = initilcategory[0].categoryid;
                }
              }
            },
            builder: (final context, final state) {
              if (state is MovieCategoryLoding) {
                return const LodingScreen();
              } else if (state is MovieCategoryFailure) {
                return FailureScreen(
                  text: state.messige,
                  ontap: () {
                    context.read<MovieCategoryCubit>().getCategory();
                  },
                );
              }
              if (state is MovieCategoryLoaded) {
                return ValueListenableBuilder(
                  valueListenable: categoryid,
                  builder: (final context, final value, final child) {
                    return MoviesScreen(categoryid: value);
                  },
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  Future<dynamic> _buildshowbuttomSheet(final BuildContext context) {
    return showModalBottomSheet(
      useSafeArea: true,
      context: context,
      builder: (final contextmodelshete) {
        return Container(
          padding: const EdgeInsets.all(10),
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      currentCategory.value,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10),
                BlocBuilder<MovieCategoryCubit, MovieCategoryState>(
                  bloc: context.read<MovieCategoryCubit>(),
                  builder: (final contextt, final state) {
                    if (state is MovieCategoryFailure) {
                      return FailureScreen(
                        text: state.messige,
                        ontap: () {
                          context.read<MovieCategoryCubit>().getCategory();
                        },
                      );
                    } else if (state is MovieCategoryLoding) {
                      return const LodingScreen();
                    }
                    if (state is MovieCategoryLoaded) {
                      final categorys =
                          state.categorizedMovies[widget.title]?[currentCategory
                              .value] ??
                          [];

                      return Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: categorys.map((final category) {
                          return InkWell(
                            onTap: () {
                              context.read<GetMoviesCubit>().getMovies(
                                category.categoryid,
                              );
                              categoryid.value = category.categoryid;
                              Navigator.pop(contextt);
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 1),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.button2,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                category.categoryName,
                                style: Theme.of(context).textTheme.labelLarge!
                                    .copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
