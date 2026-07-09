import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/constant/live_category.dart';
import 'package:nova_flix/core/di/injection_container.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/live/data/data_Sources/live_local_data_sources.dart';
import 'package:nova_flix/features/live/data/model/category_live_model.dart';
import 'package:nova_flix/features/live/presentation/bloc/category_Live_cubit/categorylive_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/get_all_live_cubit/get_all_lives_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/getlive_by_categories/live_by_category_cubit.dart';
import 'package:nova_flix/features/live/presentation/screen/all_live_screen.dart';
import 'package:nova_flix/features/live/presentation/screen/seall_live_screen.dart';
import 'package:nova_flix/features/live/presentation/widget/card_live_screend.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_search_deligate.dart';

class HomeLiveScreen extends StatefulWidget {
  const HomeLiveScreen({super.key});

  @override
  State<HomeLiveScreen> createState() => _HomeLiveScreenState();
}

class _HomeLiveScreenState extends State<HomeLiveScreen> {
  ScrollController controller = ScrollController();
  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      if (controller.position.pixels >= controller.position.maxScrollExtent) {
        context.read<GetAllLivesCubit>().fatchAllLives(redmore: true);
      }
    });
  }

  ValueNotifier<String> valueNotifier = ValueNotifier("all");
  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("live", style: Theme.of(context).textTheme.bodyMedium),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () async {
                showSearch(
                  context: context,
                  delegate: MySearchDelegate(
                    data: await sl<LiveLocalDataSources>().getDataSearch,
                    getName: (final item) => item.name,
                    // ignore: prefer_final_parameters
                    itemBuilder: (item) {
                      return CardLive(liveEntitiy: item);
                    },
                  ),
                );
              },
              icon: const Icon(Iconsax.search_normal_1_copy),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          _builscategories(),

          BlocBuilder<CategoryliveCubit, CategoryliveState>(
            builder: (final context, final state) {
              if (state is CategoryliveFailureState) {
                return FailureScreen(
                  text: state.message,
                  ontap: () {
                    context.read<CategoryliveCubit>().fatchCategory();
                  },
                );
              } else if (state is CategoryliveLodingStat) {
                return const Expanded(child: LodingScreen());
              } 
              if (state is CategoryliveLodaedState) {
                return ValueListenableBuilder(
                  valueListenable: valueNotifier,
                  builder: (final context, final value, final child) {
                    final categorys = state.categories[value] ?? [];
                    context.read<LiveByCategoryCubit>().fatchLive(
                      catedoriesId: categorys
                          .map((final e) => e.categoryId)
                          .toList(),
                    );
                    return value == 'all'
                        ? AllLiveScreen(controller: controller)
                        : CategoryScreen(categorys: categorys);
                  },
                );
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }

  SizedBox _builscategories() {
    return SizedBox(
      height: 60.h,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          children: List.generate(livecategory.length, (final index) {
            final text = livecategory[index];
            return ValueListenableBuilder(
              valueListenable: valueNotifier,
              builder: (final context, final value, final child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ChoiceChip(
                    backgroundColor: AppColors.button2,
                    selectedColor: AppColors.button,
                    padding: const EdgeInsets.all(4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                    labelStyle: text != value
                        ? Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontWeight: FontWeight.w300,
                          )
                        : Theme.of(
                            context,
                          ).textTheme.labelLarge!.copyWith(color: Colors.white),
                    onSelected: (final value) {
                      valueNotifier.value = text;
                    },
                    label: Text(text),
                    selected: value == text,
                  ),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key, required this.categorys});

  final List<CategoryLiveModel> categorys;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  void initState() {
    context.read<LiveByCategoryCubit>().fatchLive(
      catedoriesId: widget.categorys.map((final e) => e.categoryId).toList(),
    );
    super.initState();
  }

  @override
  Widget build(final BuildContext context) {
    return BlocBuilder<LiveByCategoryCubit, LiveByCategoryState>(
      builder: (final context, final state) {
        if (state is LiveByCategoryFailure) {
          return FailureScreen(
            text: state.message,
            ontap: () => context.read<LiveByCategoryCubit>().fatchLive(
              catedoriesId: widget.categorys
                  .map((final e) => e.categoryId)
                  .toList(),
            ),
          );
        } else if (state is LiveByCategoryLoding) {
          return const Expanded(child: LodingScreen());
        }
        if (state is LiveByCategorylodaed) {
          return Expanded(
            child: ListView.builder(
              itemCount: widget.categorys.length,
              itemBuilder: (final context, final index) {
                final categoryid = widget.categorys[index].categoryId;
                return SizedBox(
                  height: 200,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                widget.categorys[index].categoryName,
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (final context) =>
                                          SeallLiveScreen(
                                            text: widget
                                                .categorys[index]
                                                .categoryName,
                                            lives:
                                                state.lives[categoryid] ?? [],
                                          ),
                                    ),
                                  );
                                },
                                child: Text(
                                  "see all..",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 130,

                            child: ListView.builder(
                              itemCount: state.lives[categoryid]?.length ?? 0,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (final context, final index) {
                                final lives = state.lives[categoryid] ?? [];
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: SizedBox(
                                      width: 120.w,
                                      height: 150,
                                      child: Hero(
                                        tag: "${lives[index].name}/ss",
                                        child: CardLive(
                                          liveEntitiy: lives[index],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return Container();
      },
    );
  }
}
