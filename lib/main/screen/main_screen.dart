import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/di/injection_container.dart';
import 'package:nova_flix/features/live/presentation/bloc/category_Live_cubit/categorylive_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/get_all_live_cubit/get_all_lives_cubit.dart';
import 'package:nova_flix/features/live/presentation/bloc/getlive_by_categories/live_by_category_cubit.dart';
import 'package:nova_flix/features/live/presentation/screen/home_live_screen.dart';
import 'package:nova_flix/features/movies/presentation/bloc/get_All_void_cubit/get_allvoid_cubit.dart';
import 'package:nova_flix/features/series/presentation/bloc/get_all_series/get_all_series_cubit.dart';

import '../../features/movies/presentation/screen/home_movie_screen.dart';
import '../../features/series/presentation/screen/home_series.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  ValueNotifier<int> currentIndex = ValueNotifier(0);
  final Map<int, Widget> _screensCache = {};

  Widget _buildScreen(final int index) {
    if (_screensCache.containsKey(index)) {
      return _screensCache[index]!;
    }

    late Widget newScreen;

    switch (index) {
      case 0:
        newScreen = MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (final context) =>
                  sl<CategoryliveCubit>()..fatchCategory(),
            ),
            BlocProvider(
              create: (final context) =>
                  sl<GetAllLivesCubit>()..fatchAllLives(),
            ),
            BlocProvider(create: (final context) => sl<LiveByCategoryCubit>()),
          ],
          child: const HomeLiveScreen(),
        );
        break;
      case 1:
        newScreen = BlocProvider(
          create: (final context) => sl<GetAllvoidCubit>(),
          child: const HomeMovieScreen(),
        );
        break;
      case 2:
        newScreen = BlocProvider(
          create: (final context) => sl<GetAllSeriesCubit>(),
          child: const HomeSeries(),
        );
        break;
      case 3:
        newScreen = Container();
        break;
    }

    // نخزنها في الكاش بعد أول مرة
    _screensCache[index] = newScreen;
    return newScreen;
  }

  //     --------------------build
  @override
  Widget build(final BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentIndex,
      builder: (final context, final value, final child) => Scaffold(
        bottomNavigationBar: NavigationBar(
          elevation: 0.0,

          height: 70,
          labelTextStyle: WidgetStateTextStyle.resolveWith((final states) {
            if (states.contains(WidgetState.selected)) {
              return Theme.of(
                context,
              ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500);
            } else if (states.contains(WidgetState.disabled)) {
              return Theme.of(
                context,
              ).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w200);
            }
            return Theme.of(
              context,
            ).textTheme.labelMedium!.copyWith(fontWeight: FontWeight.w200);
          }),
          selectedIndex: value,
          onDestinationSelected: (final newValue) {
            currentIndex.value = newValue;
          },

          shadowColor: Colors.white,
          indicatorColor: Colors.white.withValues(alpha: 0.05, blue: 1, red: 1),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          destinations: [
            NavigationDestination(
              icon: value == 0
                  ? iconGradient(Icons.live_tv_rounded)
                  : const Icon(Icons.live_tv_rounded),
              label: "Live TV",
            ),

            NavigationDestination(
              icon: value == 1
                  ? iconGradient(Icons.movie_outlined)
                  : const Icon(
                      Icons.movie_outlined,
                      color: Colors.white60,
                      size: 20,
                    ),
              label: "Movies",
            ),
            NavigationDestination(
              icon: value == 2
                  ? iconGradient(Icons.tv)
                  : const Icon(Icons.tv, size: 20),
              label: "Series",
            ),
            NavigationDestination(
              icon: value == 3
                  ? iconGradient(Icons.tv)
                  : const Icon(Iconsax.home_copy, size: 20),
              label: "EPG",
            ),
          ],
        ),
        body: IndexedStack(
          index: value,
          children: List.generate(4, (final index) => _buildScreen(index)),
        ),
      ),
    );
  }

  ShaderMask iconGradient(final IconData icon) {
    return ShaderMask(
      shaderCallback: (final Rect bounds) {
        return const LinearGradient(
          colors: [
            Color.fromARGB(255, 218, 144, 255),
            Color.fromARGB(255, 97, 36, 129),
            AppColors.primary,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(bounds);
      },
      child: Icon(
        icon,
        weight: 15,
        size: 25,
        color: Colors.white, // اللون الأساسي مش مهم قوي هنا
      ),
    );
  }
}
