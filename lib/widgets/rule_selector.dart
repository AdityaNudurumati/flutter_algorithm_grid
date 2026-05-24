import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/number_rule.dart';
import '../providers/number_provider.dart';

/// Horizontal scrollable row of [ChoiceChip]s — one per [NumberRule].
/// Rebuilds only when the selected rule changes (not on tile highlights).
class RuleSelector extends ConsumerWidget {
  const RuleSelector({super.key});

  // Rules presented to the user (excludes the internal `none` sentinel).
  static const _rules = [
    NumberRule.odd,
    NumberRule.even,
    NumberRule.prime,
    NumberRule.fibonacci,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedRuleProvider);
    final notifier = ref.read(selectedRuleProvider.notifier);
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _rules.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final rule = _rules[i];
          final isSelected = selected == rule;
          return ChoiceChip(
            label: Text(rule.displayName),
            selected: isSelected,
            onSelected: (_) => notifier.select(rule),
            selectedColor: colorScheme.primaryContainer,
            labelStyle: TextStyle(
              color: isSelected
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurface,
              fontWeight:
                  isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
            side: BorderSide(
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.outline,
            ),
            showCheckmark: false,
            tooltip: rule.description,
          );
        },
      ),
    );
  }
}
