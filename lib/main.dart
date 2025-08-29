import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/tic_tac_toe_screen.dart';

void main() {
  runApp(const TicTacToeApp());
}

class TicTacToeApp extends StatefulWidget {
  const TicTacToeApp({super.key});

  @override
  State<TicTacToeApp> createState() => _TicTacToeAppState();
}

class _TicTacToeAppState extends State<TicTacToeApp> {
  ThemeMode _mode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _mode = _mode == ThemeMode.dark
          ? ThemeMode.light
          : _mode == ThemeMode.light
              ? ThemeMode.system
              : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tic Tac Toe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _mode,
      home: Builder(
        builder: (context) => Scaffold(
          body: const TicTacToeScreen(),
          floatingActionButton: Padding(
            padding: const EdgeInsets.only(bottom: 50),
            child: FloatingActionButton.extended(
              onPressed: _toggleTheme,
              icon: const Icon(Icons.color_lens_outlined),
              label: const Text('Theme'),
            ),
          ),
        ),
      ),
    );
  }
}
