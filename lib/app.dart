import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:indies_tadka/core/constants/app_strings.dart';
import 'package:indies_tadka/core/router/app_router.dart';
import 'package:indies_tadka/core/theme/app_theme.dart';
import 'package:indies_tadka/core/theme/theme_cubit.dart';

class IndiesTadkaApp extends StatelessWidget {
  const IndiesTadkaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
