import 'package:flutter/foundation.dart';

/// Entrada bruta do [free-exercise-db](https://github.com/yuhonas/free-exercise-db) (`dist/exercises.json`).
@immutable
class CatalogExercise {
  const CatalogExercise({
    required this.id,
    required this.name,
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.equipment,
    required this.instructions,
    required this.freeExerciseDbFolder,
  });

  final String id;
  final String name;
  final List<String> primaryMuscles;
  final List<String> secondaryMuscles;
  final String equipment;

  /// Texto do dataset (inglês).
  final List<String> instructions;

  /// Prefixo da pasta em `exercises/<folder>/0.jpg` no GitHub raw.
  final String? freeExerciseDbFolder;

  factory CatalogExercise.fromJson(Map<String, dynamic> json) {
    final images =
        (json['images'] as List<dynamic>?)?.cast<String>() ?? const [];
    String? folder;
    if (images.isNotEmpty) {
      final p = images.first;
      final i = p.indexOf('/');
      folder = i > 0 ? p.substring(0, i) : null;
    }

    return CatalogExercise(
      id: json['id'] as String,
      name: json['name'] as String,
      primaryMuscles: (json['primaryMuscles'] as List<dynamic>).cast<String>(),
      secondaryMuscles:
          (json['secondaryMuscles'] as List<dynamic>?)?.cast<String>() ??
          const [],
      equipment: json['equipment'] as String? ?? '',
      instructions: (json['instructions'] as List<dynamic>).cast<String>(),
      freeExerciseDbFolder: folder,
    );
  }
}
