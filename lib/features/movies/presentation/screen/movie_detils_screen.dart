import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/helper/class/internet.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movie_detils_cubit/movie_detils_cubit.dart';
import 'package:nova_flix/features/movies/presentation/widget/custom_container_outline.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_description.dart';
import 'package:nova_flix/features/movies/presentation/widget/my_network_image.dart';
import 'package:nova_flix/core/helper/screen/youtup_play.dart';

import '../../../../core/helper/screen/video_player.dart';

class MovieDetilsScreen extends StatefulWidget {
  final int streamId;
  const MovieDetilsScreen({super.key, required this.streamId});

  @override
  State<MovieDetilsScreen> createState() => _MovieDetilsScreenState();
}

class _MovieDetilsScreenState extends State<MovieDetilsScreen> {
  @override
  void initState() {
    context.read<MovieDetilsCubit>().fatchDetilsMovie(widget.streamId);
    super.initState();
  }

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MovieDetilsCubit, MovieDetilsState>(
        builder: (final context, final state) {
          if (state is MovieDetilsFailureState) {
            return FailureScreen(
              text: state.message,
              ontap: () {
                context.read<MovieDetilsCubit>().fatchDetilsMovie(
                  widget.streamId,
                );
              },
            );
          } else if (state is MovieDetilsLodingState) {
            return const LodingScreen();
          }
          if (state is MovieDetilsLoadedState) {
            //rate
            // ignore: prefer_final_locals
            double ratingOutOf5 = (state.movieDetils.info?.rating ?? 0) / 2;
            //  genre
            List<String> newListGenre = [];
            List<String> casts = [];
            if (state.movieDetils.info?.genre != null &&
                state.movieDetils.info!.genre.trim().isNotEmpty) {
              newListGenre = state.movieDetils.info!.genre
                  .split(',')
                  .map((final e) => e.trim())
                  .toList();
            }
            if (state.movieDetils.info?.cast != null &&
                state.movieDetils.info!.cast.trim().isNotEmpty) {
              casts = state.movieDetils.info!.cast
                  .split(',')
                  .map((final e) => e.trim())
                  .toList();
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  //======================cardImag
                  SizedBox(height: 340, child: _customCardImage(state)),
                  //====================================body
                  Padding(
                    padding: const EdgeInsetsGeometry.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        //=========================Name
                        Text(
                          state.movieDetils.movieData?.name ?? "",
                          style: GoogleFonts.aboreto(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        //=====================rating and data
                        _buildRatingAndData(
                          newListGenre,
                          context,
                          state,
                          ratingOutOf5,
                        ),
                        const SizedBox(height: 10),
                        //===============================buttom in screen
                        _buildButton(state),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Text(
                              "Director   ",
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(color: Colors.white54),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              state.movieDetils.info?.director ?? "",
                              style: Theme.of(context).textTheme.labelLarge!
                                  .copyWith(color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Cast ",
                              style: Theme.of(context).textTheme.bodySmall!
                                  .copyWith(color: Colors.white54),
                              textAlign: TextAlign.start,
                            ),

                            Expanded(
                              child: Wrap(
                                children: List.generate(casts.length, (
                                  final index,
                                ) {
                                  return Card(
                                    color: Colors.white12,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        casts[index],
                                        style: Theme.of(
                                          context,
                                        ).textTheme.labelMedium,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        MovieDescription(
                          description:
                              state.movieDetils.info?.description ?? "",
                        ),

                        const SizedBox(height: 10),
                        const Divider(color: AppColors.primary),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return Container();
        },
      ),
    );
  }

  Column _buildButton(final MovieDetilsLoadedState state) {
    final bool ismoreInfo = state.movieDetils.info?.tmdbUrl.isNotEmpty ?? false;
    final bool isyoutupetralier =
        state.movieDetils.info?.youtubeTrailer.isNotEmpty ?? false;
    final bool isWatchVideo =
        (state.movieDetils.movieData?.streamId != 0) &&
        (state.movieDetils.movieData?.containerExtension.trim().isNotEmpty ??
            false);

    return Column(
      children: [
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
                              type: ApiConstant.movie,
                              typevideo:
                                  state
                                      .movieDetils
                                      .movieData
                                      ?.containerExtension ??
                                  "",
                              stermid:
                                  state.movieDetils.movieData?.streamId
                                      .toString() ??
                                  "",
                            ),
                          ),
                        );
                      }
                    : null,
                color: isWatchVideo ? AppColors.button : Colors.white54,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: CustomBottn(
                coloricon: isyoutupetralier ? Colors.white : Colors.white38,
                colorText: isyoutupetralier ? Colors.white : Colors.white38,
                ontp: isyoutupetralier
                    ? () async {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (final context) => WatchTrailerButton(
                              youtubeUrl:
                                  state.movieDetils.info?.youtubeTrailer ?? "",
                            ),
                          ),
                        );
                      }
                    : null,
                text: "Watch Trailer ",
                icon: Iconsax.play,
                color: AppColors.button2,
              ),
            ),
          ],
        ),
        SizedBox(
          width: double.infinity,
          child: CustomBottn(
            ontp: () {
              if (ismoreInfo) {
                InternetConnection.instance.mylaunchUrl(
                  state.movieDetils.info?.tmdbUrl ?? "",
                  context,
                );
              }
            },
            coloricon: ismoreInfo ? Colors.white : Colors.white38,
            colorText: ismoreInfo ? Colors.white : Colors.white38,
            text: "More info ",
            icon: Icons.attach_file,
            color: AppColors.button2,
          ),
        ),
      ],
    );
  }

  Row _buildRatingAndData(
    final List<String> newListGenre,
    final BuildContext context,
    final MovieDetilsLoadedState state,
    final double ratingOutOf5,
  ) {
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: List.generate(newListGenre.length, (final index) {
              return Card(
                color: Colors.white12,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    newListGenre[index],
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              );
            }),
          ),
        ),

        Row(
          children: [
            Text(
              (state.movieDetils.info?.releasedate != null &&
                      state.movieDetils.info!.releasedate.length >= 4)
                  ? state.movieDetils.info!.releasedate.substring(0, 4)
                  : "",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(width: 4),
            RatingBarIndicator(
              rating: ratingOutOf5,
              itemBuilder: (final context, final index) =>
                  const Icon(Icons.star, color: Colors.amber),
              itemCount: 5,
              itemSize: 10, // حجم كل نجمة
              direction: Axis.horizontal,
            ),
          ],
        ),
      ],
    );
  }

  Stack _customCardImage(final MovieDetilsLoadedState state) {
    return Stack(
      children: [
        Mynetworkimage(imageUrl: state.movieDetils.info?.movieImage ?? ""),

        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 30),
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
                    _buildImageCard(state),
                    SizedBox(
                      height: 300.h,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomContainerOutlin(
                            icon: Icons.star_border_outlined,
                            textvalue:
                                state.movieDetils.info?.rating.toStringAsFixed(
                                  1,
                                ) ??
                                "",
                            textkey: "rating",
                          ),
                          CustomContainerOutlin(
                            icon: Icons.flag_outlined,
                            textvalue:
                                state.movieDetils.info?.country ?? "unknown",
                            textkey: "country",
                          ),
                          CustomContainerOutlin(
                            icon: Icons.timer_outlined,
                            textvalue: state.movieDetils.info?.duration ?? "",
                            textkey: "Duration",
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
          top: 0,
          left: 10,
          child: SafeArea(
            child: CircleAvatar(
              backgroundColor: Colors.black87,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Container _buildImageCard(final MovieDetilsLoadedState state) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [const BoxShadow(blurRadius: 5, color: AppColors.primary)],
        gradient: const LinearGradient(colors: [Colors.white, Colors.white]),
      ),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(15),
        child: SizedBox(
          height: 300.h,
          width: 200.w,
          child: Mynetworkimage(
            imageUrl: state.movieDetils.info?.movieImage ?? "",
          ),
        ),
      ),
    );
  }
}
