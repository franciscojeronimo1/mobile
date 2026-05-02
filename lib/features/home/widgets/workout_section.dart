import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/workout.dart';
import 'exercise_card.dart';

class WorkoutSection extends StatelessWidget {
  const WorkoutSection({super.key, required this.workout});

  final Workout workout;

  @override
  Widget build(BuildContext context) {
    final count = workout.exercises.length;
    final label =
        '${workout.name.toUpperCase()} — $count ${count == 1 ? 'EXERCÍCIO' : 'EXERCÍCIOS'}';
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
          child: Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.sectionLabel,
            ),
          ),
        ),
        ...workout.exercises.map(
          (exercise) => Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: ExerciseCard(workoutName: workout.name, exercise: exercise),
          ),
        ),
      ],
    );
  }
}
