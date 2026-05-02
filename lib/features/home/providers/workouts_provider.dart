import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/workout.dart';
import '../../../data/repositories/workout_repository.dart';
import 'filters_provider.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  return const WorkoutRepository();
});

final workoutsProvider = FutureProvider<List<Workout>>((ref) async {
  final repository = ref.watch(workoutRepositoryProvider);
  return repository.loadAll();
});

/// Treinos após aplicar o filtro de grupo muscular e o texto de busca.
/// Treinos sem nenhum exercício resultante são removidos da lista.
final filteredWorkoutsProvider = Provider<AsyncValue<List<Workout>>>((ref) {
  final workoutsAsync = ref.watch(workoutsProvider);
  final filters = ref.watch(filtersProvider);

  return workoutsAsync.whenData((workouts) {
    final query = filters.query.trim().toLowerCase();
    final muscle = filters.muscleGroup;

    final result = <Workout>[];
    for (final workout in workouts) {
      final filteredExercises = workout.exercises
          .where((exercise) {
            final matchesMuscle =
                muscle == MuscleFilter.all ||
                exercise.muscleGroup.toLowerCase() == muscle.key;

            if (!matchesMuscle) return false;
            if (query.isEmpty) return true;

            final inName = exercise.name.toLowerCase().contains(query);
            final inMuscles = exercise.musclesLabel.any(
              (m) => m.toLowerCase().contains(query),
            );
            return inName || inMuscles;
          })
          .toList(growable: false);

      if (filteredExercises.isNotEmpty) {
        result.add(workout.copyWith(exercises: filteredExercises));
      }
    }
    return result;
  });
});
