import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/main/routing/app_routing.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';

import '../../domain/entity/movie_entitiy.dart';

class CustomCardMovies extends StatelessWidget {
  final MovieEntitiy movie;

  const CustomCardMovies({super.key, required this.movie});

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
          Navigator.pushNamed(
            context,
            AppRouting.movieSDetils,
            arguments: movie.streamId,
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 180,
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
                      imageUrl: movie.streamIcon,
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
                          movie.rating.toString(),
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 2),
                        RatingBarIndicator(
                          rating: movie.rating5based,
                          itemBuilder: (final context, final index) =>
                              const Icon(Icons.star, color: Colors.amber),
                          itemCount: 5,
                          itemSize: 10, // حجم كل نجمة
                          direction: Axis.horizontal,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          movie.name,
                          style: Theme.of(context).textTheme.labelMedium,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ],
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
