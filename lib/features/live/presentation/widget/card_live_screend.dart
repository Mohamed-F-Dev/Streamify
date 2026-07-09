import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/screen/video_player.dart';
import '../../../movies/presentation/widget/my_network_image.dart';
import '../../domain/entity/live_entitiy.dart';

class CardLive extends StatelessWidget {
  final LiveEntitiy liveEntitiy;
  const CardLive({super.key, required this.liveEntitiy});

  @override
  Widget build(final BuildContext context) {
    return Material(
      color: Colors.transparent,

      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (final context) => VideoAppSafe(
                type: liveEntitiy.streamType,
                typevideo: "m3u8",
                stermid: liveEntitiy.streamId.toString(),
              ),
            ),
          );
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Container(
                foregroundDecoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: AlignmentGeometry.bottomCenter,
                    end: AlignmentGeometry.center,
                    colors: [Colors.black, Colors.black87, Colors.transparent],
                  ),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: SizedBox(
                    height: 120.h,
                    width: double.infinity,
                    child: Mynetworkimage(
                      fit: BoxFit.fill,
                      imageUrl: liveEntitiy.streamIcon,
                    ),
                  ),
                ),
              ),
              Positioned(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          liveEntitiy.name,
                          style: Theme.of(context).textTheme.labelMedium!
                              .copyWith(fontWeight: FontWeight.w400),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
