import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../data/exercise_lookup.dart';
import '../home/providers/workouts_provider.dart';
import 'exercise_detail_extra.dart';
import 'widgets/alternating_network_images.dart';
import '../home/widgets/stick_figure_icon.dart';

class ExerciseDetailPage extends ConsumerWidget {
  const ExerciseDetailPage({super.key, required this.exerciseId, this.extra});

  final String exerciseId;
  final ExerciseDetailExtra? extra;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutsAsync = ref.watch(workoutsProvider);

    return workoutsAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: const Text('Erro')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Não foi possível carregar os treinos.\n$error',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
      data: (workouts) {
        final exercise =
            extra?.exercise ?? findExerciseById(workouts, exerciseId);
        final workoutName =
            extra?.workoutName ??
            findWorkoutNameForExercise(workouts, exerciseId) ??
            '';

        if (exercise == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Exercício')),
            body: const Center(child: Text('Exercício não encontrado.')),
          );
        }

        final textTheme = Theme.of(context).textTheme;
        final uris = exercise.freeExerciseDbImageUris;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.textPrimary,
            elevation: 0,
            title: Text(
              exercise.name,
              style: textTheme.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            children: [
              if (workoutName.isNotEmpty)
                Text(
                  workoutName.toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.sectionLabel,
                  ),
                ),
              if (workoutName.isNotEmpty) const SizedBox(height: 8),
              Text(exercise.musclesText, style: textTheme.bodyMedium),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.badgeBackground,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  exercise.repsLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (uris.length >= 2) ...[
                AlternatingNetworkImages(imageUris: uris),
                const SizedBox(height: 8),
                Text(
                  'Animação com imagens do free-exercise-db (alternância 0.jpg / 1.jpg).',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 11),
                ),
              ] else ...[
                Center(
                  child: StickFigureIcon(
                    iconKey: exercise.iconKey,
                    muscleGroup: exercise.muscleGroup,
                    size: 120,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Sem pasta free-exercise-db definida para este exercício.',
                  style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 24),
              Text(
                'Como fazer',
                style: textTheme.titleMedium?.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 4),
              Text(
                'Texto dos passos vem do catálogo (inglês), como no free-exercise-db.',
                style: textTheme.bodyMedium?.copyWith(fontSize: 11),
              ),
              const SizedBox(height: 12),
              ...List.generate(exercise.instructions.length, (i) {
                final step = exercise.instructions[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.chipSelected,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          step,
                          style: textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                            fontSize: 14,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 12),
              Text(
                'Catálogo de exercícios e imagens: yuhonas/free-exercise-db (Unlicense).',
                style: textTheme.bodyMedium?.copyWith(fontSize: 11),
              ),
            ],
          ),
        );
      },
    );
  }
}
