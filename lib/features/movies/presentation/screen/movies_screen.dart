import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nova_flix/core/helper/class/app_resposive.dart';
import 'package:nova_flix/core/helper/screen/failer_screen.dart';
import 'package:nova_flix/core/helper/screen/loding_screen.dart';
import 'package:nova_flix/features/movies/presentation/bloc/movies_cubit/get_movies_cubit.dart';
import '../widget/custom_card_movie.dart';

class MoviesScreen extends StatelessWidget {
  final String categoryid;
  const MoviesScreen({super.key, required this.categoryid});

  @override
  Widget build(final BuildContext context) {
    return BlocBuilder<GetMoviesCubit, GetMoviesState>(
      builder: (final context, final state) {
        if (state is GetMoviesLodingState) {
          return const LodingScreen();
        } else if (state is GetMoviesfailureState) {
          return FailureScreen(
            text: state.message,
            ontap: () {
              context.read<GetMoviesCubit>().getMovies(categoryid);
            },
          );
        }
        if (state is GetMoviesloadedState) {
          return Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: AppResposive.instance.isTablet(context) ? 3 : 2,
                childAspectRatio: 0.7,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: state.movies.length,
              itemBuilder: (final context, final index) {
                return CustomCardMovies(movie: state.movies[index]);
              },
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  // AppBar _buildAppbar(BuildContext context) {
  //   return AppBar(
  //     actions: [
  //       IconButton(
  //         onPressed: () {
  //           final state = context.read<GetMoviesCubit>().state;
  //           if (state is GetMoviesloadedState) {
  //             final moviesNames = state.movies;
  //             showSearch(
  //               context: context,
  //               delegate: MySearchDelegate(data: moviesNames),
  //             );
  //           } else {
  //             showSearch(
  //               context: context,
  //               delegate: MySearchDelegate(data: []),
  //             );
  //           }
  //         },
  //         icon: Icon(Iconsax.search_normal_copy),
  //       ),
  //     ],
  //     backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  //     elevation: 0.0,

  //     title: Text(
  //       arg.categoryName,
  //       style: GoogleFonts.zillaSlab(fontSize: 22, fontWeight: FontWeight.bold),
  //     ),
  //   );
  // }
}
  // final Argcategory arg;