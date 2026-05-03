import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/theme/app_theme.dart';
import 'features/exercise_detail/exercise_detail_extra.dart';
import 'features/exercise_detail/exercise_detail_page.dart';
import 'features/home/home_page.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/exercise/:exerciseId',
      builder: (context, state) {
        final id = Uri.decodeComponent(state.pathParameters['exerciseId']!);
        final extra = state.extra as ExerciseDetailExtra?;
        return ExerciseDetailPage(exerciseId: id, extra: extra);
      },
    ),
  ],
);

class AcademiaFitProApp extends StatelessWidget {
  const AcademiaFitProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Academia FitPro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: _router,
    );
  }
}
