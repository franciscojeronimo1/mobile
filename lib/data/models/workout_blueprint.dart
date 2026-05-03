import 'package:flutter/foundation.dart';

import '../mapping/catalog_muscle_mapper.dart';
import 'catalog_exercise.dart';
import 'exercise.dart';
import 'workout.dart';

@immutable
class WorkoutSlot {
  const WorkoutSlot({
    required this.exerciseId,
    required this.sets,
    required this.reps,
    this.displayName,
    this.muscleGroup,
    this.musclesLabel,
  });

  final String exerciseId;
  final int sets;
  final String reps;

  /// Nome mostrado na UI (ex. \"Prancha\"). Se nulo, usa o nome do catálogo.
  final String? displayName;

  /// Sobrescreve o grupo para filtros/chips (ex.: `abdomen` para prancha ilustrada por outro movimento).
  final String? muscleGroup;

  /// Sobrescreve subtítulo dos músculos (PT). Se nulo, deriva do catálogo.
  final List<String>? musclesLabel;

  factory WorkoutSlot.fromJson(Map<String, dynamic> json) {
    return WorkoutSlot(
      exerciseId: json['exerciseId'] as String,
      sets: (json['sets'] as num).toInt(),
      reps: json['reps'].toString(),
      displayName: json['displayName'] as String?,
      muscleGroup: json['muscleGroup'] as String?,
      musclesLabel: (json['musclesLabel'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }
}

@immutable
class WorkoutBlueprint {
  const WorkoutBlueprint({
    required this.id,
    required this.name,
    required this.entries,
  });

  final String id;
  final String name;
  final List<WorkoutSlot> entries;

  factory WorkoutBlueprint.fromJson(Map<String, dynamic> json) {
    return WorkoutBlueprint(
      id: json['id'] as String,
      name: json['name'] as String,
      entries: (json['entries'] as List<dynamic>)
          .map((e) => WorkoutSlot.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
    );
  }

  /// Monta o treino da academia a partir do catálogo global (free-exercise-db).
  Workout resolve(Map<String, CatalogExercise> catalogById) {
    final exercises = <Exercise>[];
    for (final slot in entries) {
      final cat = catalogById[slot.exerciseId];
      if (cat == null) {
        debugPrint(
          'WorkoutBlueprint: exerciseId ausente no catálogo: ${slot.exerciseId}',
        );
        continue;
      }
      exercises.add(
        CatalogMuscleMapper.toUiExercise(
          cat,
          sets: slot.sets,
          reps: slot.reps,
          nameOverride: slot.displayName,
          muscleGroupOverride: slot.muscleGroup,
          musclesLabelOverride: slot.musclesLabel,
        ),
      );
    }
    return Workout(id: id, name: name, exercises: exercises);
  }
}
