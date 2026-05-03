import 'package:flutter/foundation.dart';

import 'exercise.dart';

@immutable
class Workout {
  const Workout({
    required this.id,
    required this.name,
    required this.exercises,
  });

  final String id;
  final String name;
  final List<Exercise> exercises;

  Workout copyWith({List<Exercise>? exercises}) {
    return Workout(id: id, name: name, exercises: exercises ?? this.exercises);
  }
}
