import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/number_provider.dart';

/// Displays a single number cell.
///
/// Uses [select] to subscribe only to its own highlight state, so a rule
/// change triggers at most 100 tile rebuilds — one per cell — instead of
/// re-running the full widget tree from the top.
class NumberTile extends ConsumerWidget {
  final int number;

  const NumberTile({super.key, required this.number});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHighlighted = ref.watch(
      highlightedNumbersProvider.select((set) => set.contains(number)),
    );
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final targetColor = isHighlighted
        ? colorScheme.primaryContainer
        // ignore: deprecated_member_use
        : colorScheme.surfaceVariant;

    final targetTextColor = isHighlighted
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSurfaceVariant;

    final targetElevation = isHighlighted ? 4.0 : 0.0;
    final targetBorderWidth = isHighlighted ? 2.0 : 1.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: targetColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted
              ? colorScheme.primary
              : colorScheme.outlineVariant,
          width: targetBorderWidth,
        ),
        boxShadow: isHighlighted
            ? [
                BoxShadow(
                  color: colorScheme.primary.withOpacity(0.25),
                  blurRadius: targetElevation * 2,
                  offset: const Offset(0, 2),
                ),
              ]
            : const [],
      ),
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: theme.textTheme.titleSmall!.copyWith(
            color: targetTextColor,
            fontWeight:
                isHighlighted ? FontWeight.w700 : FontWeight.w400,
          ),
          child: Text('$number'),
        ),
      ),
    );
  }
}
