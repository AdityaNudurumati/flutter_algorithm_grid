# Flutter Algorithm Grid

A production-ready Flutter app that displays numbers **1–100** in a responsive grid and lets users highlight them by rule: **Odd**, **Even**, **Prime**, or **Fibonacci**.

---

## Features

| Feature | Detail |
|---|---|
| Rule-based highlighting | Odd · Even · Prime · Fibonacci |
| Smooth animations | `AnimatedContainer` + `AnimatedSwitcher` per tile |
| Live stats | Count badge updates instantly |
| Dark mode | Follows system theme via Material 3 colour scheme |
| State management | Riverpod `StateNotifierProvider` + derived `Provider` |
| Responsive grid | 10-column `GridView.builder`, works on any phone width |

---

## Architecture

```
lib/
├── main.dart                  # App entry, ProviderScope, ThemeData
├── models/
│   └── number_rule.dart       # NumberRule enum with display metadata
├── utils/
│   └── number_algorithms.dart # Pure algorithm functions (no Flutter deps)
├── providers/
│   └── number_provider.dart   # Riverpod providers (rule, highlighted set, count)
├── screens/
│   └── home_screen.dart       # Root scaffold; does NOT rebuild on tile changes
└── widgets/
    ├── number_tile.dart        # Single cell; subscribes to its own highlight state
    ├── rule_selector.dart      # ChoiceChip row for picking a rule
    └── stats_bar.dart          # Active-rule banner + count badge
```

### State flow

```
ChoiceChip tap
  └─► selectedRuleProvider (StateNotifier<NumberRule>)
        └─► highlightedNumbersProvider (derived Set<int>)
              ├─► highlightedCountProvider (int)  ← StatsBar, AppBar chip
              └─► NumberTile.select(set.contains(n))  ← only affected tiles rebuild
```

### Algorithm complexity

| Rule | Complexity | Notes |
|---|---|---|
| Odd / Even | O(1) | Modulo check |
| Prime | O(√n) | Trial division, skips evens |
| Fibonacci | O(1) lookup | Set precomputed at class load |

---

## Getting started

```bash
flutter pub get
flutter run
```

Requires Flutter ≥ 3.16 and Dart ≥ 3.2.

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_riverpod` | ^2.5.1 | State management |
| `cupertino_icons` | ^1.0.8 | Icon font |
