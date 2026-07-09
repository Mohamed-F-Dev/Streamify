import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nova_flix/core/constant/app_colors.dart';
import 'package:nova_flix/core/constant/movies_category.dart';

import '../../../../core/constant/appi_mages.dart';
import '../../../../core/helper/class/app_resposive.dart';

class CustomSliverapbar extends StatelessWidget {
  const CustomSliverapbar({super.key});

  @override
  Widget build(final BuildContext context) {
    return SliverAppBar(
      surfaceTintColor: Colors.transparent,

      elevation: 0.0,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      pinned: true,
      floating: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 16, right: 16, bottom: 20),

        title: Padding(
          padding: const EdgeInsetsGeometry.only(bottom: 20),
          child: Text(
            "Playlist",
            style: GoogleFonts.zillaSlab(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        background: Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.center,
              colors: [
                Theme.of(context).scaffoldBackgroundColor,
                Colors.transparent,
              ],
            ),
          ),
          decoration: const BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(AppiMages.categoryAppBar),
            ),
          ),
        ),
      ),

      expandedHeight: AppResposive.instance.height(context) * 0.3,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: TabBar(
          tabAlignment: TabAlignment.start,
          padding: const EdgeInsets.all(0),
          dividerColor: AppColors.primary,
          indicatorColor: const Color.fromARGB(150, 109, 43, 145),
          unselectedLabelStyle: Theme.of(
            context,
          ).textTheme.labelLarge!.copyWith(color: Colors.white70),
          labelStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.blue,
            shadows: [const Shadow(color: AppColors.blue, blurRadius: 10)],
            // foreground: Paint()
            //   ..shader = LinearGradient(
            //     colors: [const Color.fromARGB(255, 1, 34, 141), AppColors.blue],
            //   ).createShader(const Rect.fromLTWH(0.0, 0.0, 150.0, 50.0)),
          ),
          isScrollable: true,
          tabs: List.generate(moviesCategoryMap.keys.toList().length, (
            final index,
          ) {
            return Tab(child: Text(moviesCategoryMap.keys.toList()[index]));
          }),
        ),
      ),
    );
  }
}
