import 'package:flutter/material.dart';

class Scoreboard extends StatelessWidget {
  final int xWins;
  final int oWins;
  final int draws;
  const Scoreboard({super.key, required this.xWins, required this.oWins, required this.draws});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _Item(label: 'X', value: xWins.toString(), color: Theme.of(context).colorScheme.primary, icon: Icons.close),
        _Item(label: 'O', value: oWins.toString(), color: Theme.of(context).colorScheme.tertiary, icon: Icons.panorama_fish_eye),
        _Item(label: 'Draws', value: draws.toString(), color: Theme.of(context).colorScheme.secondary, icon: Icons.pause_rounded),
      ],
    );
  }
}

class _Item extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  const _Item({required this.label, required this.value, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(label, style: textTheme.titleMedium),
            const SizedBox(width: 10),
            Text(value, style: textTheme.headlineMedium),
          ],
        ),
      ),
    );
  }
}


