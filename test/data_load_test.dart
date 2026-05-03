import 'package:flutter_test/flutter_test.dart';

import 'package:academia_fitpro/data/repositories/workout_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Carrega catálogo e treinos dos assets', () async {
    final repo = const WorkoutRepository();
    final catalog = await repo.loadCatalog();
    expect(catalog.length, greaterThan(100));

    final workouts = await repo.loadWorkouts(catalog);
    expect(workouts.length, 3);
    expect(workouts[0].exercises.isNotEmpty, true);
    expect(workouts[1].exercises.isNotEmpty, true);
    expect(workouts[2].exercises.isNotEmpty, true);
  });
}
