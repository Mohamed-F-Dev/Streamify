import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';

import '../../../movies/presentation/widget/my_description.dart';
import '../bloc/series_info/series_info_cubit.dart';

class InfoSeriesScreen extends StatelessWidget {
  final SeriesInfoLodaed state;
  const InfoSeriesScreen({super.key, required this.state});

  @override
  Widget build(final BuildContext context) {
    final List<String> cast = [];
    if (state.seriesInfo.info.cast.isNotEmpty) {
      cast.clear();
      final newList = state.seriesInfo.info.cast.split(",");
      cast.addAll(newList);
    }

    return SizedBox(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Row(
                children: [
                  Text("Cast", style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.person_4_outlined,
                    size: 20,
                    color: Colors.white38,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Wrap(
                children: List.generate(cast.length, (final index) {
                  return Card(
                    color: Colors.white12,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        cast[index],
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 10.h),

              Text("Seasons", style: Theme.of(context).textTheme.bodySmall),
              Wrap(
                children: List.generate(state.seriesInfo.seasons.length, (
                  final index,
                ) {
                  final seasons = state.seriesInfo.seasons[index];
                  return Card(
                    color: Colors.white12,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(12),
                            child: SizedBox(
                              height: 100.h,
                              width: 70,
                              child: Mynetworkimage(imageUrl: seasons.cover),
                            ),
                          ),
                          const SizedBox(height: 10),

                          Text(
                            seasons.name,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Count : ${seasons.eposideCount} ",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),
              MovieDescription(description: state.seriesInfo.info.plot),
            ],
          ),
        ),
      ),
    );
  }
}
