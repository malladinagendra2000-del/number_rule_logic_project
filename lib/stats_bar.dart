import 'package:flutter/material.dart';

import 'number_algorithms.dart';
import 'number_rule.dart';

class StatsBar extends StatelessWidget {
  final NumberRule currentRule;

  const StatsBar({super.key, required this.currentRule});

  Color _getRuleColor() {
    switch (currentRule) {
      case NumberRule.none:
        return const Color(0xFF6B7280);
      case NumberRule.odd:
        return const Color(0xFFFF6B35);
      case NumberRule.even:
        return const Color(0xFF00D9F5);
      case NumberRule.prime:
        return const Color(0xFFB347EA);
      case NumberRule.fibonacci:
        return const Color(0xFF00E676);
    }
  }

  @override
  Widget build(BuildContext context) {
    final count = NumberAlgorithms.countMatches(currentRule);
    final color = _getRuleColor();
    final percentage = (count / 100 * 100).toStringAsFixed(0);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        border: Border(
          top: BorderSide(color: color.withOpacity(0.3), width: 1),
        ),
      ),
      child: Row(
        children: [
          // Rule name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    color: color,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                  child: Text(currentRule.displayName.toUpperCase()),
                ),
                const SizedBox(height: 2),
                Text(
                  currentRule.description,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          // Count badge
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color.withOpacity(0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    color: color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                  ),
                  child: Text('$count'),
                ),
                const SizedBox(width: 4),
                const Text(
                  '/ 100',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Percentage badge
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF12121E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$percentage%',
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 12,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
