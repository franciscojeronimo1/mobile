import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/muscle_palette.dart';

class StickFigureIcon extends StatelessWidget {
  const StickFigureIcon({
    super.key,
    required this.iconKey,
    required this.muscleGroup,
    this.size = 56,
  });

  final String iconKey;
  final String muscleGroup;
  final double size;

  @override
  Widget build(BuildContext context) {
    final style = MusclePalette.of(muscleGroup);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(14),
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        'assets/icons/stick/$iconKey.svg',
        width: size * 0.7,
        height: size * 0.7,
        colorFilter: ColorFilter.mode(style.ink, BlendMode.srcIn),
      ),
    );
  }
}
