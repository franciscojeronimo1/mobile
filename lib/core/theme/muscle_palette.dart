import 'package:flutter/material.dart';

/// Cores pastel de fundo do quadrado do stick figure por grupo muscular.
/// O traço do bonequinho usa a versão "ink" (mais saturada da mesma cor).
class MuscleStyle {
  const MuscleStyle({required this.background, required this.ink});

  final Color background;
  final Color ink;
}

class MusclePalette {
  static const _styles = <String, MuscleStyle>{
    'peito': MuscleStyle(
      background: Color(0xFFEDE9FE),
      ink: Color(0xFF6D5DF6),
    ),
    'costas': MuscleStyle(
      background: Color(0xFFE3F4E2),
      ink: Color(0xFF38A169),
    ),
    'pernas': MuscleStyle(
      background: Color(0xFFFFE8DC),
      ink: Color(0xFFE26B3F),
    ),
    'biceps': MuscleStyle(
      background: Color(0xFFE0EDFF),
      ink: Color(0xFF3B82F6),
    ),
    'triceps': MuscleStyle(
      background: Color(0xFFE6F1FF),
      ink: Color(0xFF2563EB),
    ),
    'ombro': MuscleStyle(
      background: Color(0xFFFFF1D6),
      ink: Color(0xFFD97706),
    ),
    'abdomen': MuscleStyle(
      background: Color(0xFFE3F8E8),
      ink: Color(0xFF22A06B),
    ),
    'core': MuscleStyle(
      background: Color(0xFFE3F8E8),
      ink: Color(0xFF22A06B),
    ),
  };

  static const _fallback = MuscleStyle(
    background: Color(0xFFEFEFF3),
    ink: Color(0xFF6B7280),
  );

  static MuscleStyle of(String muscleGroup) =>
      _styles[muscleGroup.toLowerCase()] ?? _fallback;
}
