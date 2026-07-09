import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nova_flix/core/di/injection_container.dart';
import 'package:nova_flix/main/routing/app_routing.dart';

import '../../core/theme/theme.dart';
import '../../features/series/presentation/bloc/get_all_categoty_cubit/get_all_categorys_series_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) => BlocProvider(
        create: (context) => sl<GetAllCategorysSeriesCubit>(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.theme,
          title: 'Nova Filx',
          onGenerateRoute: AppRouting.onGenerateRoute,
        ),
      ),
    );
  }
}
