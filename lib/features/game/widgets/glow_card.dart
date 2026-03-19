import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';

class CoreGlowCard extends StatelessWidget {
  final Widget child;
  const CoreGlowCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.primary.withValues(alpha: 0.1),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: CoreCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

        child: child,
      ),
    );
  }
}
