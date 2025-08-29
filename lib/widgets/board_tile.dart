import 'package:flutter/material.dart';

class BoardTile extends StatelessWidget {
  final String value;
  final VoidCallback onTap;
  const BoardTile({super.key, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isX = value == 'X';
    final tileColor = Theme.of(context).cardTheme.color ?? colorScheme.surfaceContainerHighest;
    final borderColor = colorScheme.outlineVariant;
    final textColor = value.isEmpty
        ? colorScheme.primary
        : (isX ? colorScheme.primary : colorScheme.tertiary);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: tileColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
            child: Text(
              value,
              key: ValueKey(value),
              style: TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.w800,
                color: textColor,
                letterSpacing: 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


