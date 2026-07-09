import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/helper/class/app_resposive.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/series/presentation/bloc/series_info/series_info_cubit.dart';
import 'package:nova_flix/features/series/presentation/screen/seasons_screen.dart';
import 'package:nova_flix/features/series/presentation/widget/custom_fliexaple.dart';
import 'package:nova_flix/features/series/presentation/widget/series_info_screen.dart'
    show InfoSeriesScreen;

class SeriesDetilsScreen extends StatefulWidget {
  final String seriesId;
  const SeriesDetilsScreen({super.key, required this.seriesId});

  @override
  State<SeriesDetilsScreen> createState() => _SeriesDetilsScreenState();
}

class _SeriesDetilsScreenState extends State<SeriesDetilsScreen> {
  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      body: BlocBuilder<SeriesInfoCubit, SeriesInfoState>(
        builder: (final context, final state) {
          if (state is SeriesInfoFailure) {
            return FailureScreen(
              text: state.message,
              ontap: () {
                context.read<SeriesInfoCubit>().getSeriesInfo(
                  seriesId: widget.seriesId,
                );
              },
            );
          } else if (state is SeriesInfoLodingState) {
            return const LodingScreen();
          }
          if (state is SeriesInfoLodaed) {
            final hasMultipleSeasons =
                state.seriesInfo.episodes.keys.length > 1;
            final tabTitle = hasMultipleSeasons ? "Seasons" : "Episodes";
            return DefaultTabController(
              length: 2,
              child: Stack(
                children: [
                  // SizedBox(
                  //   height: kToolbarHeight + 280.h,
                  //   child: Row(
                  //     children: [
                  //       Mynetworkimage(imageUrl: state.seriesInfo.info.cover),

                  //       BackdropFilter(
                  //         filter: ImageFilter.blur(sigmaX: 15, sigmaY: 20),
                  //         child: Container(
                  //           color: Colors.black.withValues(alpha: 0.0),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  SafeArea(
                    child: NestedScrollView(
                      headerSliverBuilder:
                          (final context, final innerBoxIsScrolled) {
                            return [
                              SliverAppBar(
                                elevation: 0.0,

                                floating: true,
                                backgroundColor: Theme.of(
                                  context,
                                ).scaffoldBackgroundColor,

                                expandedHeight:
                                    AppResposive.instance.height(context) *
                                    0.57,
                                flexibleSpace: FlexibleSpaceBar(
                                  background: Container(
                                    color: Colors.transparent,

                                    child: CustomFlexaple(state: state),
                                  ),
                                ),
                              ),
                            ];
                          },
                      body: Container(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        child: Column(
                          children: [
                            TabBar(
                              padding: const EdgeInsets.all(0),
                              tabAlignment: TabAlignment.center,
                              labelPadding: const EdgeInsets.symmetric(
                                horizontal: 30,
                              ),

                              labelStyle: Theme.of(context).textTheme.bodyLarge,
                              isScrollable: true,

                              indicatorColor: AppColors.button,
                              dividerColor: Theme.of(
                                context,
                              ).scaffoldBackgroundColor,

                              unselectedLabelStyle: Theme.of(
                                context,
                              ).textTheme.bodyMedium,
                              tabs: [
                                const Tab(text: "About "),
                                Tab(text: tabTitle),
                              ],
                            ),
                            Expanded(
                              child: TabBarView(
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  InfoSeriesScreen(state: state),
                                  SeasonsScreen(state: state),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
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
}
