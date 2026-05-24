import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/number_rule.dart';
import '../utils/number_algorithms.dart';

// ---------------------------------------------------------------------------
// Selected rule — a simple StateNotifier so toggling the same rule deselects.
// ---------------------------------------------------------------------------

class _SelectedRuleNotifier extends StateNotifier<NumberRule> {
  _SelectedRuleNotifier() : super(NumberRule.none);

  /// Selecting the active rule again resets to [NumberRule.none] (toggle off).
  void select(NumberRule rule) {
    state = (state == rule) ? NumberRule.none : rule;
  }
}

final selectedRuleProvider =
    StateNotifierProvider<_SelectedRuleNotifier, NumberRule>(
  (ref) => _SelectedRuleNotifier(),
);

// ---------------------------------------------------------------------------
// Highlighted numbers — derived from the selected rule.
// Riverpod only recomputes this when selectedRuleProvider changes.
// ---------------------------------------------------------------------------

final highlightedNumbersProvider = Provider<Set<int>>((ref) {
  final rule = ref.watch(selectedRuleProvider);
  if (rule == NumberRule.none) return const {};

  return {
    for (int i = 1; i <= 100; i++)
      if (_matches(i, rule)) i,
  };
});

bool _matches(int n, NumberRule rule) {
  switch (rule) {
    case NumberRule.none:
      return false;
    case NumberRule.odd:
      return NumberAlgorithms.isOdd(n);
    case NumberRule.even:
      return NumberAlgorithms.isEven(n);
    case NumberRule.prime:
      return NumberAlgorithms.isPrime(n);
    case NumberRule.fibonacci:
      return NumberAlgorithms.isFibonacci(n);
  }
}

// ---------------------------------------------------------------------------
// Count — derived so the stats bar doesn't trigger tile rebuilds.
// ---------------------------------------------------------------------------

final highlightedCountProvider = Provider<int>((ref) {
  return ref.watch(highlightedNumbersProvider).length;
});
