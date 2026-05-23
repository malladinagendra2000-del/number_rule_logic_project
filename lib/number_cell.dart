import 'package:flutter/material.dart';

import 'number_rule.dart';

class NumberCell extends StatefulWidget {
  final int number;
  final bool isHighlighted;
  final NumberRule currentRule;

  const NumberCell({
    super.key,
    required this.number,
    required this.isHighlighted,
    required this.currentRule,
  });

  @override
  State<NumberCell> createState() => _NumberCellState();
}

class _NumberCellState extends State<NumberCell>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    if (widget.isHighlighted) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(NumberCell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isHighlighted != oldWidget.isHighlighted ||
        widget.currentRule != oldWidget.currentRule) {
      if (widget.isHighlighted) {
        _controller.forward(from: 0);
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getHighlightColor() {
    switch (widget.currentRule) {
      case NumberRule.none:
        return Colors.transparent;
      case NumberRule.odd:
        return const Color(0xFFFF6B35); // vivid orange
      case NumberRule.even:
        return const Color(0xFF00D9F5); // electric cyan
      case NumberRule.prime:
        return const Color(0xFFB347EA); // vibrant purple
      case NumberRule.fibonacci:
        return const Color(0xFF00E676); // bright green
    }
  }

  Color _getTextColor() {
    if (!widget.isHighlighted) return const Color(0xFF6B7280);
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final highlightColor = _getHighlightColor();

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isHighlighted ? _scaleAnimation.value : 1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: widget.isHighlighted
                  ? highlightColor.withOpacity(0.15)
                  : const Color(0xFF1E1E2E),
              border: Border.all(
                color: widget.isHighlighted
                    ? highlightColor.withOpacity(0.8 * _glowAnimation.value)
                    : const Color(0xFF2D2D3F),
                width: widget.isHighlighted ? 1.5 : 1.0,
              ),
              boxShadow: widget.isHighlighted
                  ? [
                      BoxShadow(
                        color: highlightColor
                            .withOpacity(0.35 * _glowAnimation.value),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: widget.isHighlighted
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: widget.isHighlighted ? highlightColor : _getTextColor(),
                  fontFamily: 'monospace',
                ),
                child: Text(
                  '${widget.number}',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
