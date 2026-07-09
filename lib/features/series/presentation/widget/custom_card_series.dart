import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';
import 'package:nova_flix/main/routing/app_routing.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../movies/presentation/widget/my_network_image.dart';

class CustomCardSeris extends StatelessWidget {
  final SeriesEntity series;

  const CustomCardSeris({super.key, required this.series});

  @override
  Widget build(final BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.sacundry],
        ),
        color: AppColors.blue,
      ),
      child: InkWell(
        onTap: () {
          print(
            "===============================================${series.seriesId}",
          );
          Navigator.pushNamed(
            context,
            AppRouting.seriesDetils,
            arguments: series.seriesId.toString(),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 200,

                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(15),
                  child: Container(
                    foregroundDecoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                        colors: [
                          Theme.of(context).cardColor,
                          Colors.transparent,
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Mynetworkimage(
                      imageUrl: series.image,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          series.rating.toString(),
                          style: Theme.of(context).textTheme.labelSmall!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 2),
                        RatingBarIndicator(
                          rating: series.raing5base,
                          itemBuilder: (final context, final index) =>
                              const Icon(Icons.star, color: Colors.amber),
                          itemCount: 5,
                          itemSize: 10, // حجم كل نجمة
                          direction: Axis.horizontal,
                        ),
                      ],
                    ),
                    Text(
                      series.name,
                      style: Theme.of(context).textTheme.labelSmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
