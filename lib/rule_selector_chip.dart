import 'package:flutter/material.dart';

import 'number_rule.dart';

class RuleSelectorChip extends StatelessWidget {
  final NumberRule rule;
  final NumberRule selectedRule;
  final ValueChanged<NumberRule> onSelected;

  const RuleSelectorChip({
    super.key,
    required this.rule,
    required this.selectedRule,
    required this.onSelected,
  });

  Color _getRuleColor() {
    switch (rule) {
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

  bool get _isSelected => rule == selectedRule;

  @override
  Widget build(BuildContext context) {
    final color = _getRuleColor();

    return GestureDetector(
      onTap: () => onSelected(rule),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: _isSelected ? color.withValues(alpha:  0.2) : const Color(0xFF1E1E2E),
          border: Border.all(
            color: _isSelected ? color : const Color(0xFF2D2D3F),
            width: _isSelected ? 1.5 : 1.0,
          ),
          boxShadow: _isSelected
              ? [
                  BoxShadow(
                    color: color.withValues(alpha:  0.3),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              rule.emoji,
              style: TextStyle(
                fontSize: 14,
                color: _isSelected ? color : const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              rule.displayName,
              style: TextStyle(
                fontSize: 12,
                fontWeight:
                    _isSelected ? FontWeight.bold : FontWeight.normal,
                color: _isSelected ? color : const Color(0xFF6B7280),
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
