/// Enum representing each filter rule the user can select.
/// Each value carries display metadata used directly in the UI.
enum NumberRule {
  none,
  odd,
  even,
  prime,
  fibonacci;

  String get displayName {
    switch (this) {
      case NumberRule.none:
        return 'None';
      case NumberRule.odd:
        return 'Odd';
      case NumberRule.even:
        return 'Even';
      case NumberRule.prime:
        return 'Prime';
      case NumberRule.fibonacci:
        return 'Fibonacci';
    }
  }

  String get description {
    switch (this) {
      case NumberRule.none:
        return 'No filter applied';
      case NumberRule.odd:
        return 'Not divisible by 2';
      case NumberRule.even:
        return 'Divisible by 2';
      case NumberRule.prime:
        return 'Exactly 2 factors';
      case NumberRule.fibonacci:
        return 'In the Fibonacci sequence';
    }
  }

  /// Icon codepoint for each rule (Material Icons).
  String get iconLabel {
    switch (this) {
      case NumberRule.none:
        return 'grid_on';
      case NumberRule.odd:
        return 'exposure_neg_1';
      case NumberRule.even:
        return 'exposure_zero';
      case NumberRule.prime:
        return 'star';
      case NumberRule.fibonacci:
        return 'timeline';
    }
  }
}
