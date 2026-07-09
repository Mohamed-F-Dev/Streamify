import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_description.dart';

import '../../../../core/api/api_constant.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/helper/screen/video_player.dart';
import '../../../movies/presentation/widget/custom_container_outline.dart';
import '../../../movies/presentation/widget/my_network_image.dart';
import '../../domain/Entity/series_detils_entity.dart';
import '../widget/custom_fliexaple.dart';

class EpisodeDetilsScreen extends StatelessWidget {
  final SubEpisodeEntity data;
  const EpisodeDetilsScreen({super.key, required this.data});

  @override
  Widget build(final BuildContext context) {
    final bool isWatchVideo = data.containerExtention.isNotEmpty;
    return Scaffold(
      body: Column(
        children: [
          _buidimage(context),
          const SizedBox(height: 10),
          Text(
            data.title,
            style: GoogleFonts.aboreto(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CustomBottn(
                  colorText: Colors.white,
                  coloricon: Colors.white,
                  text: "Watch Now",
                  icon: Iconsax.play,
                  ontp: isWatchVideo
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (final context) => VideoAppSafe(
                                type: ApiConstant.series,
                                typevideo: data.containerExtention,

                                stermid: data.id,
                              ),
                            ),
                          );
                        }
                      : null,
                  color: isWatchVideo ? AppColors.button : Colors.white54,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          MovieDescription(description: data.info.plot),
        ],
      ),
    );
  }

  SizedBox _buidimage(final context) {
    return SizedBox(
      height: 320.h,
      child: Stack(
        children: [
          Mynetworkimage(imageUrl: data.info.image),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.black.withValues(alpha: 0.1)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      buildImageCard(data.info.image),
                      SizedBox(
                        height: 250.h,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomContainerOutlin(
                              isSeries: true,
                              icon: Icons.star_border_outlined,
                              textvalue: data.info.rating.toString(),

                              textkey: "rating",
                            ),
                            CustomContainerOutlin(
                              isSeries: true,
                              icon: Icons.watch_later_outlined,
                              textvalue: data.info.duration,
                              textkey: "duration",
                            ),
                            CustomContainerOutlin(
                              isSeries: true,
                              icon: Icons.calendar_month,
                              textvalue: data.info.season,
                              textkey: "season",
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
          Positioned(
            left: 5,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: SafeArea(
                child: CircleAvatar(
                  radius: 16.w,
                  backgroundColor: Colors.black45,
                  child: Center(child: Icon(Icons.arrow_back_ios, size: 15.w)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
//  CustomBottn(
//                 ontp: () {
//                   if (ismoreInfo) {
//                     InternetConnection.instance.mylaunchUrl(
//                       "https://www.themoviedb.org/tv/1884056-العشق-المر-مدبلج}",
//                       context,
//                     );
//                   }
//                 },
//                 coloricon: ismoreInfo ? Colors.white : Colors.white38,
//                 colorText: ismoreInfo ? Colors.white : Colors.white38,
//                 text: "More info ",
//                 icon: Icons.attach_file,
//                 color: AppColors.button2,
//               ),