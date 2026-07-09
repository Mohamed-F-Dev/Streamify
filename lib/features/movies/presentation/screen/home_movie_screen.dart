import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/constant/movies_category.dart';
import 'package:nova_flix/core/di/injection_container.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/movies/data/data_sources/movie_local_data_sources.dart';
import 'package:nova_flix/features/movies/data/data_sources/movies_remote_data_sources.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';
import 'package:nova_flix/main/routing/app_routing.dart';
import 'package:nova_flix/features/movies/presentation/bloc/get_All_void_cubit/get_allvoid_cubit.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_search_deligate.dart';
import 'package:sliver_tools/sliver_tools.dart';

import '../../../../core/helper/class/app_resposive.dart';
import '../widget/custom_card_movie.dart';

class HomeMovieScreen extends StatefulWidget {
  const HomeMovieScreen({super.key});

  @override
  State<HomeMovieScreen> createState() => _CategorScreenState();
}

class _CategorScreenState extends State<HomeMovieScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.addListener(() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent) {
          context.read<GetAllvoidCubit>().getAllVoid(readmore: true);
        }
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0.0,

        title: Text(
          "Discover Movies",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () {
                showSearch(
                  context: context,
                  delegate: MySearchDelegate(
                    getName: (final item) => item.name,
                    itemBuilder: (final item) => CustomCardMovies(movie: item),
                    data: sl<MovieLocalDataSources>().getDataSearch,
                  ),
                );
              },
              icon: const Icon(Iconsax.search_normal_1_copy),
            ),
          ),
        ],
      ),
      body: BlocBuilder<GetAllvoidCubit, GetAllvoidState>(
        builder: (final context, final state) {
          return CustomScrollView(
            controller: scrollController,
            slivers: [
              if (state is GetAllVoidLodingState)
                const SliverFillRemaining(child: LodingScreen())
              else if (state is GetAllvoidfailyreState)
                SliverFillRemaining(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: FailureScreen(
                      text: state.message,
                      ontap: () {
                        context.read<GetAllvoidCubit>().getAllVoid();
                      },
                    ),
                  ),
                )
              else if (state is GetAllvoidLoadedState)
                MultiSliver(
                  children: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //=============================categories
                            _buildCategory(context),
                            //============================= lastModifi
                            const SizedBox(height: 10),
                            Text(
                              "Last Modified (10)",
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 14),

                            _buildRowImage(state),
                            const SizedBox(height: 14),
                            Text(
                              "Top Rated ",
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 18.sp,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    //===== Movies Grid =====
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 5,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              AppResposive.instance.isTablet(context) ? 3 : 2,
                          childAspectRatio: 0.7,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                        delegate: SliverChildBuilderDelegate((
                          final context,
                          final index,
                        ) {
                          return CustomCardMovies(movie: state.movies[index]);
                        }, childCount: state.movies.length),
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }

  SizedBox _buildRowImage(final GetAllvoidLoadedState state) {
    return SizedBox(
      height: 150,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(state.lastmodifi.length, (final index) {
            return InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouting.movieSDetils,
                  arguments: state.lastmodifi[index].streamId,
                );
              },
              child: Container(
                constraints: const BoxConstraints(maxWidth: 110),
                margin: const EdgeInsets.symmetric(horizontal: 12),

                decoration: const BoxDecoration(
                  boxShadow: [
                    BoxShadow(color: Colors.white, offset: Offset(2, 0)),
                  ],
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(15),
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(2),
                    topRight: Radius.circular(2),
                  ),
                  color: AppColors.button,
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(20),
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(2),
                    topRight: Radius.circular(2),
                  ),
                  child: Mynetworkimage(
                    fit: BoxFit.fill,
                    imageUrl: state.lastmodifi[index].streamIcon,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  SizedBox _buildCategory(final BuildContext context) {
    return SizedBox(
      height: 70.h,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 10,
          children: List.generate(moviesCategoryMap.keys.length, (final index) {
            final categories = moviesCategoryMap.keys.toList();
            return InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouting.movieCategoryScreen,
                  arguments: categories[index],
                );
              },
              child: Container(
                height: 35,
                margin: const EdgeInsets.symmetric(horizontal: 0),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: AlignmentGeometry.bottomCenter,
                    end: AlignmentGeometry.topCenter,

                    colors: [AppColors.primary, AppColors.sacundry],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      blurRadius: 0.1,
                      offset: Offset(1, 1),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    categories[index],
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
