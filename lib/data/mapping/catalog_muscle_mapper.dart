import '../models/exercise.dart';
import '../models/catalog_exercise.dart';

/// Liga `primaryMuscles` do dataset (EN) às chaves dos filtros da app + ícones stick.
abstract final class CatalogMuscleMapper {
  static const _enToPt = <String, String>{
    'abdominals': 'Abdômen',
    'abductors': 'Abdutores',
    'adductors': 'Adutores',
    'biceps': 'Bíceps',
    'calves': 'Panturrilhas',
    'chest': 'Peito',
    'forearms': 'Antebraço',
    'glutes': 'Glúteos',
    'hamstrings': 'Posteriores',
    'lats': 'Dorsal',
    'lower back': 'Lombar',
    'middle back': 'Costas',
    'neck': 'Pescoço',
    'quadriceps': 'Quadríceps',
    'shoulders': 'Ombros',
    'traps': 'Trapézio',
    'triceps': 'Tríceps',
  };

  /// Primeiro músculo primário define o grupo do chip (Peito, Costas, …).
  static String appMuscleGroup(List<String> primary) {
    if (primary.isEmpty) return 'costas';
    switch (primary.first.toLowerCase()) {
      case 'chest':
        return 'peito';
      case 'shoulders':
      case 'neck':
        return 'ombro';
      case 'triceps':
        return 'triceps';
      case 'biceps':
      case 'forearms':
        return 'biceps';
      case 'lats':
      case 'middle back':
      case 'lower back':
      case 'traps':
        return 'costas';
      case 'quadriceps':
      case 'hamstrings':
      case 'calves':
      case 'glutes':
      case 'adductors':
      case 'abductors':
        return 'pernas';
      case 'abdominals':
        return 'abdomen';
      default:
        return 'costas';
    }
  }

  static List<String> muscleLabelsPt(
    List<String> primary,
    List<String> secondary,
  ) {
    final seen = <String>{};
    final out = <String>[];
    for (final m in [...primary, ...secondary]) {
      final key = m.toLowerCase();
      final pt = _enToPt[key] ?? m;
      if (seen.add(pt)) out.add(pt);
      if (out.length >= 3) break;
    }
    return out;
  }

  static String iconKeyForGroup(String muscleGroup) {
    switch (muscleGroup) {
      case 'peito':
        return 'chest';
      case 'costas':
        return 'back';
      case 'pernas':
        return 'legs';
      case 'biceps':
        return 'biceps';
      case 'triceps':
        return 'triceps';
      case 'ombro':
        return 'shoulders';
      case 'abdomen':
        return 'abdomen';
      default:
        return 'chest';
    }
  }

  static Exercise toUiExercise(
    CatalogExercise cat, {
    required int sets,
    required String reps,
    String? nameOverride,
    String? muscleGroupOverride,
    List<String>? musclesLabelOverride,
  }) {
    final muscleGroup =
        muscleGroupOverride ?? appMuscleGroup(cat.primaryMuscles);
    final labels =
        musclesLabelOverride ??
        muscleLabelsPt(cat.primaryMuscles, cat.secondaryMuscles);
    return Exercise(
      id: cat.id,
      name: nameOverride ?? cat.name,
      muscleGroup: muscleGroup,
      musclesLabel: labels,
      sets: sets,
      reps: reps,
      iconKey: iconKeyForGroup(muscleGroup),
      instructions: cat.instructions,
      freeExerciseDbFolder: cat.freeExerciseDbFolder,
    );
  }
}
