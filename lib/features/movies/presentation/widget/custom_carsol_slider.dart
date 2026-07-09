import 'package:carousel_slider/carousel_slider.dart';

import 'package:flutter/material.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';
import 'package:nova_flix/features/series/domain/Entity/seires_entity.dart';

import '../../../../main/routing/app_routing.dart';

class CutomCarsooulSlider extends StatelessWidget {
  final List<SeriesEntity> data;
  const CutomCarsooulSlider({super.key, required this.data});

  @override
  Widget build(final BuildContext context) {
    // ignore: prefer_final_locals
    ValueNotifier<int> currentindex = ValueNotifier<int>(0);

    return Column(
      children: [
        CarouselSlider(
          items: data.map((final e) {
            return Builder(
              builder: (final context) {
                return InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRouting.seriesDetils,
                      arguments: e.seriesId.toString(),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(10),
                    child: Container(
                      foregroundDecoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: AlignmentGeometry.bottomCenter,
                          end: AlignmentGeometry.center,
                          colors: [
                            Theme.of(context).scaffoldBackgroundColor,
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Mynetworkimage(imageUrl: e.image),
                    ),
                  ),
                );
              },
            );
          }).toList(),
          options: CarouselOptions(
            height: 170,

            // aspectRatio: 2 / 1,
            viewportFraction: 0.35,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 8),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            enlargeCenterPage: true,
            enlargeFactor: 0.4,
            disableCenter: false,

            scrollDirection: Axis.horizontal,
            onPageChanged: (final index, final reason) {
              currentindex.value = index;
            },
          ),
        ),
        SizedBox(
          height: 8,
          child: ValueListenableBuilder(
            valueListenable: currentindex,
            builder: (final context, final value, final child) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                data.length,
                (final index) => AnimatedContainer(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: value == index ? 17 : 6,
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: value == index ? AppColors.sacundry : Colors.white54,
                    // shape: value != index
                    //     ? BoxShape.circle
                    //     : BoxShape.rectangle,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
