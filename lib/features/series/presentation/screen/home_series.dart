import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/constant/series_category.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/main/routing/app_routing.dart';
import 'package:nova_flix/features/movies/presentation/widget/custom_carsol_slider.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_search_deligate.dart';
import 'package:nova_flix/features/series/data/data_sources/series_local_data_sources.dart';
import 'package:nova_flix/features/series/presentation/bloc/get_all_series/get_all_series_cubit.dart';
import 'package:nova_flix/features/series/presentation/widget/custom_card_series.dart';
import 'package:sliver_tools/sliver_tools.dart';

import '../../../../core/helper/class/app_resposive.dart';

class HomeSeries extends StatefulWidget {
  const HomeSeries({super.key});

  @override
  State<HomeSeries> createState() => _HomeSeriesState();
}

class _HomeSeriesState extends State<HomeSeries> {
  ScrollController controller = ScrollController();
  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      if (controller.position.pixels >= controller.position.maxScrollExtent) {
        context.read<GetAllSeriesCubit>().fatchSeries(readMore: true);
      }
    });
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Series", style: Theme.of(context).textTheme.bodyLarge),
        actions: [
          Padding(
            padding: const EdgeInsetsGeometry.all(0.8),
            child: IconButton(
              onPressed: () async {
                final data =
                    await SeriesLocalDataSourcesImpl.getAllSeriesCache();
                if (!context.mounted) return;
                showSearch(
                  context: context,
                  delegate: MySearchDelegate(
                    data: data,
                    getName: (final item) => item.name,
                    itemBuilder: (final item) => CustomCardSeris(series: item),
                  ),
                );
              },
              icon: const Icon(Iconsax.search_normal_1_copy),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        controller: controller,
        slivers: [
          BlocBuilder<GetAllSeriesCubit, GetAllSeriesState>(
            builder: (final context, final state) {
              if (state is GetAllSeriesLoding) {
                return const SliverFillRemaining(child: LodingScreen());
              } else if (state is GetAllSeriesfailure) {
                return SliverFillRemaining(
                  child: FailureScreen(
                    text: state.message,
                    ontap: () {
                      context.read<GetAllSeriesCubit>().fatchSeries();
                    },
                  ),
                );
              }
              if (state is GetAllSeriesloaded) {
                return MultiSliver(
                  children: [
                    SliverToBoxAdapter(child: _buildCategory()),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Last Modified (10)",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 7),

                            CutomCarsooulSlider(data: state.lastmodifi),
                          ],
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Top Rated ",
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 18.sp,
                              ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              AppResposive.instance.isTablet(context) ? 3 : 2,
                          childAspectRatio: 0.65,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                        ),
                        delegate: SliverChildBuilderDelegate((
                          final context,
                          final index,
                        ) {
                          return CustomCardSeris(series: state.series[index]);
                        }, childCount: state.series.length),
                      ),
                    ),
                  ],
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }

  SizedBox _buildCategory() {
    final keys = groupedSeriesCategory.keys.toList();
    return SizedBox(
      height: 60.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: keys.length,
        itemBuilder: (final context, final index) {
          return Center(
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouting.seriesCategory,
                  arguments: keys[index],
                );
              },
              child: Container(
                height: 35,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 7),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: AlignmentGeometry.topCenter,
                    end: AlignmentGeometry.bottomCenter,
                    colors: [AppColors.sacundry, AppColors.primary],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.white,
                      blurRadius: 2,
                      offset: Offset(1, 1),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    keys[index],
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
