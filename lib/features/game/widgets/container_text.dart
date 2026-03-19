import 'package:flutter/material.dart';

class ContainerText extends StatelessWidget {
  final String text;
  const ContainerText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.primary.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.primary.withValues(alpha: 0.2),
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          text,
          style: textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.bold,
            color: color.primary,
          ),
        ),
      ),
    );
  }
}
