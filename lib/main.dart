import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    // ProviderScope is the Riverpod dependency-injection root.
    // It must wrap the entire widget tree.
    const ProviderScope(
      child: AlgorithmGridApp(),
    ),
  );
}

class AlgorithmGridApp extends StatelessWidget {
  const AlgorithmGridApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Algorithm Grid',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6750A4),
        brightness: brightness,
      ),
      chipTheme: const ChipThemeData(
        side: BorderSide.none,
      ),
    );
  }
}
