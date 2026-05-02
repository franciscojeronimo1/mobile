import 'package:flutter/foundation.dart';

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
  });

  final String id;
  final String name;

  /// Chave usada no filtro e na paleta de cores: peito, costas, pernas, biceps, etc.
  final String muscleGroup;

  /// Lista de músculos exibida no subtítulo do card. Ex: ["Peitoral maior", "Tríceps"].
  final List<String> musclesLabel;

  final int sets;

  /// Pode ser numérico ("10") ou tempo ("45s"), por isso é String.
  final String reps;

  /// Identifica o SVG: `assets/icons/stick/<iconKey>.svg`.
  final String iconKey;

  String get repsLabel => '$sets × $reps';

  String get musclesText => musclesLabel.join(' · ');

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] as String,
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String,
      musclesLabel: (json['musclesLabel'] as List<dynamic>)
          .map((e) => e as String)
          .toList(growable: false),
      sets: (json['sets'] as num).toInt(),
      reps: json['reps'].toString(),
      iconKey: json['iconKey'] as String,
    );
  }
}
