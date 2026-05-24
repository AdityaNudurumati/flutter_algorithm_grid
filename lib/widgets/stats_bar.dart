import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/number_rule.dart';
import '../providers/number_provider.dart';

/// Displays the active rule name and the highlighted count.
/// Subscribes only to [highlightedCountProvider] and [selectedRuleProvider]
/// so grid tiles are never touched when this widget rebuilds.
class StatsBar extends ConsumerWidget {
  const StatsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rule = ref.watch(selectedRuleProvider);
    final count = ref.watch(highlightedCountProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final hasFilter = rule != NumberRule.none;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: hasFilter
            ? colorScheme.secondaryContainer
            : colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasFilter
              ? colorScheme.secondary
              : colorScheme.outlineVariant,
        ),
      ),
      child: Row(
        children: [
          Icon(
            hasFilter ? Icons.filter_alt : Icons.filter_alt_off,
            size: 20,
            color: hasFilter
                ? colorScheme.onSecondaryContainer
                : colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                hasFilter
                    ? 'Showing: ${rule.displayName}'
                    : 'Select a rule to highlight numbers',
                key: ValueKey(rule),
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: hasFilter
                      ? colorScheme.onSecondaryContainer
                      : colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          if (hasFilter) ...[
            const SizedBox(width: 8),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) => ScaleTransition(
                scale: anim,
                child: child,
              ),
              child: Container(
                key: ValueKey(count),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colorScheme.secondary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count',
                  style: theme.textTheme.labelMedium!.copyWith(
                    color: colorScheme.onSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
