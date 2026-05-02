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

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      name: json['name'] as String,
      exercises: (json['exercises'] as List<dynamic>)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList(growable: false),
    );
  }

  Workout copyWith({List<Exercise>? exercises}) {
    return Workout(
      id: id,
      name: name,
      exercises: exercises ?? this.exercises,
    );
  }
}
