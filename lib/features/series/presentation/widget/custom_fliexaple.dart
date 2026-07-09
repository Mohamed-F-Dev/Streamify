import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/features/series/presentation/bloc/series_info/series_info_cubit.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/helper/screen/youtup_play.dart';
import '../../../movies/presentation/widget/custom_container_outline.dart';
import '../../../movies/presentation/widget/my_network_image.dart';

class CustomFlexaple extends StatefulWidget {
  final SeriesInfoLodaed state;
  const CustomFlexaple({super.key, required this.state});

  @override
  State<CustomFlexaple> createState() => _CustomFlexapleState();
}

class _CustomFlexapleState extends State<CustomFlexaple> {
  final List<String> gener = [];

  @override
  Widget build(final BuildContext context) {
    final bool isyoutupeTralier =
        widget.state.seriesInfo.info.youtubeTrailer.isNotEmpty;
    //=================genre
    if (widget.state.seriesInfo.info.genre.isNotEmpty) {
      gener.clear();
      final newList = widget.state.seriesInfo.info.genre.split(",");
      gener.addAll(newList);
    }

    //======================cast

    return Column(
      children: [
        const SizedBox(height: 5),
        _customCardImage(widget.state, context),
        const SizedBox(height: 3),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                widget.state.seriesInfo.info.name,
                style: GoogleFonts.aboreto(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Row(
                    children: List.generate(
                      gener.length > 2 ? 2 : gener.length,
                      (final index) {
                        return Container(
                          constraints: BoxConstraints(maxWidth: 150.w),
                          child: Card(
                            color: Colors.white12,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                gener[index],
                                style: Theme.of(context).textTheme.labelSmall!
                                    .copyWith(fontWeight: FontWeight.w400),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Spacer(),
                  SizedBox(width: 4.w),
                  const Text('|'),
                  SizedBox(width: 4.w),
                  Text(
                    widget.state.seriesInfo.info.date,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  SizedBox(width: 5.w),
                  const Text('|'),
                  SizedBox(width: 5.w),

                  Text(
                    widget.state.seriesInfo.info.ratingbased.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(width: 1),
                  RatingBarIndicator(
                    rating: widget.state.seriesInfo.info.ratingbased.toDouble(),
                    itemBuilder: (final context, final index) =>
                        const Icon(Icons.star, color: Colors.amber),
                    itemCount: 5,
                    itemSize: 10, // حجم كل نجمة
                    direction: Axis.horizontal,
                  ),
                ],
              ),
              _buildButton(isyoutupeTralier, context),
            ],
          ),
        ),
      ],
    );
  }

  SizedBox _buildButton(
    final bool isyoutupeTralier,
    final BuildContext context,
  ) {
    return SizedBox(
      width: double.infinity,
      child: CustomBottn(
        coloricon: isyoutupeTralier ? Colors.white : Colors.white38,
        colorText: isyoutupeTralier ? Colors.white : Colors.white38,
        ontp: isyoutupeTralier
            ? () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (final context) => WatchTrailerButton(
                      youtubeUrl: widget.state.seriesInfo.info.youtubeTrailer,
                    ),
                  ),
                );
              }
            : null,
        text: "Watch Trailer ",
        icon: Iconsax.play,
        color: AppColors.button2,
      ),
    );
  }

  Container _customCardImage(
    final SeriesInfoLodaed state,
    final BuildContext context,
  ) {
    return Container(
      color: Colors.transparent,
      foregroundDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentGeometry.bottomCenter,
          end: AlignmentGeometry.center,
          colors: [
            Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.5),

            Colors.transparent,
            Colors.transparent,
            Colors.transparent,
          ],
        ),
      ),
      child: SizedBox(
        height: 280.h,
        child: Stack(
          children: [
            Mynetworkimage(imageUrl: state.seriesInfo.info.cover),
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 10),
              child: Container(color: Colors.black.withValues(alpha: 0.0)),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        buildImageCard(state.seriesInfo.info.cover),
                        SizedBox(
                          height: 250.h,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomContainerOutlin(
                                isSeries: true,
                                icon: Icons.star_border_outlined,
                                textvalue: state.seriesInfo.info.rating,

                                textkey: "rating",
                              ),
                              CustomContainerOutlin(
                                isSeries: true,
                                icon: Icons.person_4_outlined,
                                textvalue: state.seriesInfo.info.director,
                                textkey: "director",
                              ),
                              CustomContainerOutlin(
                                isSeries: true,
                                icon: Icons.timer_outlined,
                                textvalue: state.seriesInfo.info.episodeRunTime,
                                textkey: "min/ep",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Container buildImageCard(final String image) {
  return Container(
    padding: const EdgeInsets.all(4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      boxShadow: const [BoxShadow(blurRadius: 5, color: AppColors.primary)],
      gradient: const LinearGradient(colors: [Colors.white, Colors.white]),
    ),
    child: ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(15),
      child: SizedBox(
        height: 250.h,
        width: 180.w,
        child: Mynetworkimage(imageUrl: image),
      ),
    ),
  );
}
