import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum MuscleFilter {
  all('all', 'Todos'),
  peito('peito', 'Peito'),
  costas('costas', 'Costas'),
  pernas('pernas', 'Pernas'),
  biceps('biceps', 'Bíceps'),
  triceps('triceps', 'Tríceps'),
  ombro('ombro', 'Ombro'),
  abdomen('abdomen', 'Abdômen');

  const MuscleFilter(this.key, this.label);

  final String key;
  final String label;
}

@immutable
class FiltersState {
  const FiltersState({
    this.muscleGroup = MuscleFilter.all,
    this.query = '',
  });

  final MuscleFilter muscleGroup;
  final String query;

  FiltersState copyWith({MuscleFilter? muscleGroup, String? query}) {
    return FiltersState(
      muscleGroup: muscleGroup ?? this.muscleGroup,
      query: query ?? this.query,
    );
  }
}

class FiltersNotifier extends Notifier<FiltersState> {
  @override
  FiltersState build() => const FiltersState();

  void selectMuscle(MuscleFilter filter) {
    state = state.copyWith(muscleGroup: filter);
  }

  void setQuery(String query) {
    state = state.copyWith(query: query);
  }
}

final filtersProvider =
    NotifierProvider<FiltersNotifier, FiltersState>(FiltersNotifier.new);
