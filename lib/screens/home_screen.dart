import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/number_provider.dart';
import '../widgets/number_tile.dart';
import '../widgets/rule_selector.dart';
import '../widgets/stats_bar.dart';

/// Root screen of the app.
///
/// The grid itself only passes [number] down to [NumberTile]; each tile
/// manages its own highlight subscription, so changing a rule does NOT
/// rebuild this widget — only the affected tiles rebuild.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch only the count so the AppBar badge stays live without
    // rebuilding the full scaffold on every tile-highlight change.
    final count = ref.watch(highlightedCountProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text(
          'Algorithm Grid',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (count > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Chip(
                label: Text('$count highlighted'),
                avatar: const Icon(Icons.check_circle_outline, size: 16),
                visualDensity: VisualDensity.compact,
              ),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rule chips
          const Padding(
            padding: EdgeInsets.only(top: 12, bottom: 4),
            child: RuleSelector(),
          ),
          // Active rule + count banner
          const StatsBar(),
          // Number grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                physics: const BouncingScrollPhysics(),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 10,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                ),
                itemCount: 100,
                itemBuilder: (context, index) =>
                    NumberTile(number: index + 1),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
