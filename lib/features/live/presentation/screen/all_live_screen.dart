import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/helper/class/app_resposive.dart';
import 'package:nova_flix/features/live/presentation/bloc/get_all_live_cubit/get_all_lives_cubit.dart';
import 'package:nova_flix/features/live/presentation/widget/card_live_screend.dart';
import 'package:nova_flix/features/series/presentation/bloc/get_all_series/get_all_series_cubit.dart';
import '../../../../core/helper/screen/failer_screen.dart';
import '../../../../core/helper/screen/loding_screen.dart';

class AllLiveScreen extends StatelessWidget {
  const AllLiveScreen({super.key, required this.controller});

  final ScrollController controller;

  @override
  Widget build(final BuildContext context) {
    return BlocBuilder<GetAllLivesCubit, GetAllLivesState>(
      builder: (final context, final state) {
        if (state is GetAllLivesLodaing) {
          return const Expanded(child: LodingScreen());
        } else if (state is GetAllLivesFailure) {
          return FailureScreen(
            text: state.message,
            ontap: () {
              context.read<GetAllSeriesCubit>();
            },
          );
        }
        if (state is GetAllLivesILodaied) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                controller: controller,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount: AppResposive.instance.isTablet(context)
                      ? 4
                      : 3,
                ),
                itemCount: state.lives.length,
                itemBuilder: (final context, final index) {
                  return CardLive(liveEntitiy: state.lives[index]);
                },
              ),
            ),
          );
        }
        return Container();
      },
    );
  }
}
