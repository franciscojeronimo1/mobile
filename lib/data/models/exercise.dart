import 'package:flutter/foundation.dart';

import '../../core/constants/free_exercise_db.dart';

@immutable
class Exercise {
  const Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.musclesLabel,
    required this.sets,
    required this.reps,
    required this.iconKey,
    required this.instructions,
    this.freeExerciseDbFolder,
  });

  final String id;
  final String name;

  /// Chave usada no filtro e na paleta de cores: peito, costas, pernas, biceps, etc.
  final String muscleGroup;

  /// Rótulos exibidos no subtítulo do card (tipicamente em PT).
  final List<String> musclesLabel;

  final int sets;

  /// Pode ser numérico ("10") ou tempo ("45s"), por isso é String.
  final String reps;

  /// Identifica o SVG: `assets/icons/stick/<iconKey>.svg`.
  final String iconKey;

  /// Passos para a tela de detalhe (do catálogo: normalmente em inglês).
  final List<String> instructions;

  /// ID da pasta no free-exercise-db (ex.: `Barbell_Bench_Press_-_Medium_Grip`).
  /// Usado para montar `.../0.jpg` e `.../1.jpg`.
  final String? freeExerciseDbFolder;

  String get repsLabel => '$sets × $reps';

  String get musclesText => musclesLabel.join(' · ');

  bool get hasFreeExerciseDbAnimation =>
      freeExerciseDbFolder != null && freeExerciseDbFolder!.isNotEmpty;

  List<Uri> get freeExerciseDbImageUris {
    final folder = freeExerciseDbFolder;
    if (folder == null || folder.isEmpty) return const [];
    return FreeExerciseDb.animationPairUris(folder);
  }
}
