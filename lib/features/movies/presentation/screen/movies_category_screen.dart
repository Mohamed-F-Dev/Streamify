// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:nova_flix/core/constant/app_colors.dart';
// import 'package:nova_flix/core/constant/movies_category.dart';
// import 'package:nova_flix/core/helper/class/app_resposive.dart';
// import 'package:nova_flix/core/helper/screen/failer_screen.dart';
// import 'package:nova_flix/core/routing/app_routing.dart';
// import 'package:nova_flix/features/movies/data/model/movie_category.dart';

// import 'package:nova_flix/features/movies/presentation/bloc/movie_category_cubit/movie_category_cubit.dart';
// import 'package:nova_flix/features/movies/presentation/bloc/movies_cubit/get_movies_cubit.dart';

// import '../widget/custom_sliver_apbar.dart';

// class MoviesCategoryScreen extends StatefulWidget {
//   const MoviesCategoryScreen({super.key});

//   @override
//   State<MoviesCategoryScreen> createState() => _MoviesCategoryScreenState();
// }

// class _MoviesCategoryScreenState extends State<MoviesCategoryScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: moviesCategoryMap.keys.toList().length,
//       child: Scaffold(
//         body: NestedScrollView(
//           headerSliverBuilder: (context, innerBoxIsScrolled) {
//             return [CustomSliverapbar()];
//           },
//           body: BlocBuilder<MovieCategoryCubit, MovieCategoryState>(
//             builder: (context, state) {
//               if (state is MovieCategoryLoding) {
//                 return Center(child: CircularProgressIndicator());
//               } else if (state is MovieCategoryFailure) {
//                 return FailureScreen(
//                   text: state.messige,
//                   ontap: () {
//                     context.read<MovieCategoryCubit>().getCategory();
//                   },
//                 );
//               }
//               if (state is MovieCategoryLoaded) {
//                 return TabBarView(
//                   children: List.generate(
//                     moviesCategoryMap.keys.toList().length,
//                     (index) {
//                       final newlist =
//                           state.categorizedMovies[moviesCategoryMap.keys
//                               .toList()[index]];

//                       return Tabparviw(category: newlist["sddfsd"]!);
//                     },
//                   ),
//                 );
//               }
//               return SizedBox();
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Tabparviw extends StatelessWidget {
//   final List<MovieCategoryModel> category;
//   const Tabparviw({super.key, required this.category});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: GridView(
//         padding: EdgeInsets.only(top: 10),
//         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: AppResposive.instance.isTablet(context) ? 3 : 2,
//           crossAxisSpacing: 20,
//           childAspectRatio: 1.6,
//           mainAxisSpacing: 20,
//         ),

//         children: List.generate(category.length, (index) {
//           return FancyCategoryCard(
//             title: category[index].categoryName,
//             onTap: () {
//               context.read<GetMoviesCubit>().getMovies(
//                 category[index].categoryid,
//               );
//               Navigator.pushNamed(
//                 context,
//                 AppRouting.moves,
//                 arguments: Argcategory(
//                   categoryName: category[index].categoryName,
//                   categoryid: category[index].categoryid,
//                 ),
//               );
//             },
//           );
//         }),
//       ),
//     );
//   }
// }

// class FancyCategoryCard extends StatefulWidget {
//   final String title;
//   final void Function()? onTap;
//   const FancyCategoryCard({super.key, required this.title, this.onTap});

//   @override
//   State<FancyCategoryCard> createState() => _FancyCategoryCardState();
// }

// class _FancyCategoryCardState extends State<FancyCategoryCard>
//     with SingleTickerProviderStateMixin {
//   double _scale = 1.0;

//   void _onTapDown(TapDownDetails details) {
//     setState(() => _scale = 0.96);
//   }

//   void _onTapUp(TapUpDetails details) {
//     setState(() => _scale = 1.0);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: widget.onTap,
//       onTapDown: _onTapDown,
//       onTapUp: _onTapUp,
//       onTapCancel: () => setState(() => _scale = 1.0),
//       child: AnimatedScale(
//         scale: _scale,
//         duration: const Duration(milliseconds: 150),
//         curve: Curves.easeOut,
//         child: Container(
//           padding: EdgeInsets.symmetric(horizontal: 15),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(20),
//             gradient: const LinearGradient(
//               begin: Alignment.bottomCenter,
//               end: Alignment.topCenter,
//               colors: [
//                 Colors.black,
//                 Colors.black,
//                 AppColors.primary,
//                 // Color.fromARGB(255, 0, 0, 0),
//                 // Colors.transparent,
//                 // Color.fromARGB(255, 62, 62, 66),
//               ],
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.6),
//                 blurRadius: 12,
//                 offset: const Offset(2, 6),
//               ),
//             ],
//             border: Border(
//               top: BorderSide(
//                 color: Colors.blueAccent.withOpacity(0.4),
//                 width: 1.5,
//               ),
//             ),
//           ),
//           child: Center(
//             child: Text(
//               widget.title,
//               style: Theme.of(
//                 context,
//               ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
