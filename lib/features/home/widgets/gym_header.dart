import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../providers/filters_provider.dart';

class GymHeader extends ConsumerStatefulWidget {
  const GymHeader({super.key});

  @override
  ConsumerState<GymHeader> createState() => _GymHeaderState();
}

class _GymHeaderState extends ConsumerState<GymHeader> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: ref.read(filtersProvider).query);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final query = ref.watch(filtersProvider).query;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.headerBackground,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Academia FitPro', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Seus treinos de hoje',
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 16),
            _SearchField(
              controller: _controller,
              showClear: query.isNotEmpty,
              onChanged: (value) =>
                  ref.read(filtersProvider.notifier).setQuery(value),
              onClear: () {
                _controller.clear();
                ref.read(filtersProvider.notifier).setQuery('');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.showClear,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final bool showClear;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.headerSearchField,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          const Icon(Icons.search, size: 20, color: AppColors.headerSearchIcon),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              cursorColor: Colors.white,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Buscar exercício...',
                hintStyle: const TextStyle(
                  color: AppColors.headerSearchIcon,
                  fontSize: 14,
                ),
                suffixIcon: showClear
                    ? IconButton(
                        onPressed: onClear,
                        icon: const Icon(
                          Icons.close,
                          color: AppColors.headerSearchIcon,
                          size: 18,
                        ),
                        visualDensity: VisualDensity.compact,
                      )
                    : null,
              ),
            ),
          ),
          if (!showClear) const SizedBox(width: 12),
        ],
      ),
    );
  }
}
