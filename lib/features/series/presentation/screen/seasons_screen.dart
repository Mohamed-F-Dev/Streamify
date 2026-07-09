import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';
import 'package:nova_flix/features/series/presentation/bloc/series_info/series_info_cubit.dart';
import 'package:nova_flix/main/routing/app_routing.dart';

import '../../../../core/constant/app_colors.dart';
import '../../domain/Entity/series_detils_entity.dart';

class SeasonsScreen extends StatefulWidget {
  final SeriesInfoLodaed state;
  const SeasonsScreen({super.key, required this.state});

  @override
  State<SeasonsScreen> createState() => _SeasonsScreenState();
}

class _SeasonsScreenState extends State<SeasonsScreen> {
  late ValueNotifier<String> currunKey;
  @override
  void initState() {
    super.initState();

    final map = widget.state.seriesInfo.episodes;
    if (map.isNotEmpty) {
      currunKey = ValueNotifier(map.keys.toList()[0]);
    } else {
      currunKey = ValueNotifier("");
    }
  }

  @override
  Widget build(final BuildContext context) {
    final Map<String, List<SubEpisodeEntity>> sesons =
        widget.state.seriesInfo.episodes;
    return Column(
      children: [
        sesons.keys.length > 1 ? _buidSection(sesons) : const SizedBox(),
        ValueListenableBuilder(
          valueListenable: currunKey,
          builder: (final context, final value, final child) {
            final list = sesons[value] ?? [];
            return Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (final context, final index) {
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRouting.episodeDetilsScreen,
                        arguments: list[index],
                      );
                    },
                    child: Card(
                      color: Theme.of(
                        context,
                      ).scaffoldBackgroundColor.withValues(alpha: 0.9),
                      elevation: 0.01,
                      shadowColor: Colors.white,
                      margin: const EdgeInsets.all(12),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(12),
                              child: SizedBox(
                                height: 110.h,
                                width: 100.w,

                                child: Mynetworkimage(
                                  imageUrl: list[index].info.image,
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    list[index].title,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelLarge,
                                    overflow: TextOverflow.clip,
                                  ),
                                  SizedBox(height: 10.h),
                                  Text(
                                    list[index].info.duration,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelLarge,
                                    overflow: TextOverflow.clip,
                                  ),
                                ],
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
          },
        ),
      ],
    );
  }

  Align _buidSection(final Map<String, List<SubEpisodeEntity>> sesons) {
    return Align(
      alignment: AlignmentGeometry.topCenter,
      child: SizedBox(
        height: 70,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(sesons.keys.length, (final index) {
              return ValueListenableBuilder(
                valueListenable: currunKey,
                builder: (final context, final value, final child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ChoiceChip(
                      side: BorderSide.none,
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ),
                      label: Text("Season ${sesons.keys.toList()[index]}"),
                      selected: value == sesons.keys.toList()[index],
                      selectedColor: AppColors.button,
                      disabledColor: AppColors.button2,
                      backgroundColor: AppColors.button2,
                      labelStyle: Theme.of(context).textTheme.bodySmall,
                      onSelected: (final selected) {
                        currunKey.value = sesons.keys.toList()[index];
                      },

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(12),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ),
      ),
    );
  }
}
