import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/catalog_exercise.dart';
import '../models/workout.dart';
import '../models/workout_blueprint.dart';

class WorkoutRepository {
  const WorkoutRepository();

  static const _catalogAssetPath = 'assets/data/exercise_catalog.json';
  static const _workoutsAssetPath = 'assets/data/workouts.json';

  /// `dist/exercises.json` do free-exercise-db (array na raiz).
  Future<Map<String, CatalogExercise>> loadCatalog() async {
    final raw = await rootBundle.loadString(_catalogAssetPath);
    final decoded = jsonDecode(raw);
    final List<dynamic> list;
    if (decoded is List<dynamic>) {
      list = decoded;
    } else if (decoded is Map<String, dynamic> &&
        decoded['exercises'] is List<dynamic>) {
      list = decoded['exercises'] as List<dynamic>;
    } else {
      throw const FormatException(
        'exercise_catalog.json: esperado array ou objeto com chave "exercises".',
      );
    }

    final map = <String, CatalogExercise>{};
    for (final item in list) {
      final c = CatalogExercise.fromJson(item as Map<String, dynamic>);
      map[c.id] = c;
    }
    return map;
  }

  /// Fichas da academia: apenas referências a `exerciseId` do catálogo + séries/reps.
  Future<List<Workout>> loadWorkouts(
    Map<String, CatalogExercise> catalog,
  ) async {
    final raw = await rootBundle.loadString(_workoutsAssetPath);
    final root = jsonDecode(raw) as Map<String, dynamic>;
    final schemaVersion = root['schemaVersion'];
    if (schemaVersion != 2) {
      throw FormatException(
        'workouts.json: schemaVersion=$schemaVersion (esperado 2).',
      );
    }
    final list = root['workouts'] as List<dynamic>;
    return list
        .map((e) {
          final blueprint = WorkoutBlueprint.fromJson(
            e as Map<String, dynamic>,
          );
          return blueprint.resolve(catalog);
        })
        .toList(growable: false);
  }

  Future<List<Workout>> loadAll() async {
    final catalog = await loadCatalog();
    return loadWorkouts(catalog);
  }
}
