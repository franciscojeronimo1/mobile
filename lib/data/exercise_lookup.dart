import 'models/exercise.dart';
import 'models/workout.dart';

Exercise? findExerciseById(List<Workout> workouts, String exerciseId) {
  for (final workout in workouts) {
    for (final exercise in workout.exercises) {
      if (exercise.id == exerciseId) return exercise;
    }
  }
  return null;
}

String? findWorkoutNameForExercise(List<Workout> workouts, String exerciseId) {
  for (final workout in workouts) {
    if (workout.exercises.any((e) => e.id == exerciseId)) {
      return workout.name;
    }
  }
  return null;
}
