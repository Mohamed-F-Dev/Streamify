import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/features/series/presentation/bloc/get-series-cubit/get_series_cubit_cubit.dart';

import 'package:nova_flix/features/series/presentation/bloc/get_all_categoty_cubit/get_all_categorys_series_cubit.dart';
import 'package:nova_flix/features/series/presentation/widget/custom_card_series.dart';

import '../../../../core/helper/class/app_resposive.dart';
import '../../../../core/helper/screen/loding_screen.dart';

class SeriesCategoryScreen extends StatefulWidget {
  final String keyCategory;
  const SeriesCategoryScreen({super.key, required this.keyCategory});

  @override
  State<SeriesCategoryScreen> createState() => _SeriesCategoryScreenState();
}

class _SeriesCategoryScreenState extends State<SeriesCategoryScreen> {
  ValueNotifier<int> currentIndex = ValueNotifier<int>(0);
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<GetAllCategorysSeriesCubit>().state;
      if (state is GetAllCategorysSeriesLoaded) {
        context.read<GetSeriesCubit>().getSeriesByCategory(
          categoryId: state.group[widget.keyCategory]?[0].categoryId ?? "",
        );
      }
    });

    super.initState();
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.keyCategory,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      body:
          BlocConsumer<GetAllCategorysSeriesCubit, GetAllCategorysSeriesState>(
            listener: (final context, final state) {
              if (state is GetAllCategorysSeriesLoaded) {
                context.read<GetSeriesCubit>().getSeriesByCategory(
                  categoryId:
                      state.group[widget.keyCategory]?[0].categoryId ?? "",
                );
              }
            },
            builder: (final context, final state) {
              if (state is GetAllCategorysSeriesLoding) {
                return const LodingScreen();
              } else if (state is GetAllCategorysSeriesFailure) {
                return FailureScreen(
                  text: state.message,
                  ontap: () => context
                      .read<GetAllCategorysSeriesCubit>()
                      .getAllCategories(),
                );
              }
              if (state is GetAllCategorysSeriesLoaded) {
                final data = state.group[widget.keyCategory] ?? [];

                return Column(
                  children: [
                    SizedBox(
                      height: 60.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: data.length,
                        itemBuilder: (final context, final index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ValueListenableBuilder(
                              valueListenable: currentIndex,
                              builder:
                                  (final context, final value, final child) {
                                    return ChoiceChip(
                                      side: BorderSide.none,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                        horizontal: 8,
                                      ),
                                      label: Text(data[index].categoryName),
                                      selectedColor: AppColors.button,
                                      disabledColor: AppColors.button2,
                                      backgroundColor: AppColors.button2,
                                      labelStyle: value == index
                                          ? Theme.of(
                                              context,
                                            ).textTheme.labelLarge!.copyWith(
                                              fontWeight: FontWeight.w500,
                                            )
                                          : Theme.of(
                                              context,
                                            ).textTheme.labelMedium,

                                      onSelected: (final selected) {
                                        currentIndex.value = index;
                                        context
                                            .read<GetSeriesCubit>()
                                            .getSeriesByCategory(
                                              categoryId:
                                                  state
                                                      .group[widget
                                                          .keyCategory]?[index]
                                                      .categoryId ??
                                                  "",
                                            );
                                      },

                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(12),
                                      ),

                                      selected: value == index,
                                    );
                                  },
                            ),
                          );
                        },
                      ),
                    ),

                    BlocBuilder<GetSeriesCubit, GetSeriesState>(
                      builder: (final context, final state) {
                        if (state is GetSeriesLoding) {
                          return const Column(
                            children: [SizedBox(height: 150), LodingScreen()],
                          );
                        } else if (state is GetSeriesFailure) {
                          return ValueListenableBuilder(
                            valueListenable: currentIndex,
                            builder: (final context, final value, final child) {
                              return FailureScreen(
                                text: state.message,
                                ontap: () {
                                  context
                                      .read<GetSeriesCubit>()
                                      .getSeriesByCategory(
                                        categoryId: data[value].categoryId,
                                      );
                                },
                              );
                            },
                          );
                        }
                        if (state is GetSeriesLoaded) {
                          if (state.series.isEmpty) {
                            return Expanded(
                              child: Center(
                                child: Text(
                                  "Not Found",
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ),
                            );
                          }
                          return Expanded(
                            child: GridView.builder(
                              itemCount: state.series.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount:
                                        AppResposive.instance.isTablet(context)
                                        ? 3
                                        : 2,
                                    childAspectRatio: 0.65,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 10,
                                  ),
                              itemBuilder: (final context, final index) {
                                return CustomCardSeris(
                                  series: state.series[index],
                                );
                              },
                            ),
                          );
                        }
                        return Container();
                      },
                    ),
                  ],
                );
              }
              return Container();
            },
          ),
    );
  }
}
