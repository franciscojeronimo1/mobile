import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/workout.dart';

class WorkoutRepository {
  const WorkoutRepository();

  static const _assetPath = 'assets/data/workouts.json';

  Future<List<Workout>> loadAll() async {
    final raw = await rootBundle.loadString(_assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final list = json['workouts'] as List<dynamic>;
    return list
        .map((e) => Workout.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}
