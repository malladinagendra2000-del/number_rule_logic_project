import 'package:flutter/material.dart';

import 'number_algorithms.dart';
import 'number_cell.dart';
import 'number_rule.dart';
import 'rule_selector_chip.dart';
import 'stats_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  NumberRule _selectedRule = NumberRule.none;
  Set<int> _matchingNumbers = {};

  late AnimationController _headerController;
  late Animation<double> _headerFade;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _headerFade = CurvedAnimation(
      parent: _headerController,
      curve: Curves.easeOut,
    );
    _headerController.forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  void _onRuleSelected(NumberRule rule) {
    if (rule == _selectedRule) {
      // Toggle off
      setState(() {
        _selectedRule = NumberRule.none;
        _matchingNumbers = {};
      });
      return;
    }
    setState(() {
      _selectedRule = rule;
      _matchingNumbers = NumberAlgorithms.getMatchingNumbers(rule);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF12121E),
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ──────────────────────────────────────────────
            FadeTransition(
              opacity: _headerFade,
              child: _buildHeader(),
            ),

            // ── Rule Selectors ───────────────────────────────────────
            _buildRuleSelector(),

            const SizedBox(height: 8),

            // ── Legend Row ───────────────────────────────────────────
            if (_selectedRule != NumberRule.none) _buildLegend(),

            // ── Number Grid ──────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 10,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: 100,
                  itemBuilder: (context, index) {
                    final number = index + 1;
                    return NumberCell(
                      number: number,
                      isHighlighted: _matchingNumbers.contains(number),
                      currentRule: _selectedRule,
                    );
                  },
                ),
              ),
            ),

            // ── Stats Bar ────────────────────────────────────────────
            StatsBar(currentRule: _selectedRule),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          // Icon
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E2E),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2D2D3F)),
            ),
            child: const Center(
              child: Text(
                '#',
                style: TextStyle(
                  color: Color(0xFFB347EA),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Number Grid',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                '1 – 100  ·  Select a rule to highlight',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.4),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRuleSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF2D2D3F)),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: NumberRule.values.map((rule) {
            if (rule == NumberRule.none) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: RuleSelectorChip(
                rule: rule,
                selectedRule: _selectedRule,
                onSelected: _onRuleSelected,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildLegend() {
    Color ruleColor;
    switch (_selectedRule) {
      case NumberRule.odd:
        ruleColor = const Color(0xFFFF6B35);
        break;
      case NumberRule.even:
        ruleColor = const Color(0xFF00D9F5);
        break;
      case NumberRule.prime:
        ruleColor = const Color(0xFFB347EA);
        break;
      case NumberRule.fibonacci:
        ruleColor = const Color(0xFF00E676);
        break;
      default:
        ruleColor = Colors.transparent;
    }

    return AnimatedOpacity(
      opacity: _selectedRule != NumberRule.none ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 200),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 0),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: ruleColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: ruleColor, width: 1.5),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'Highlighted',
              style: TextStyle(
                color: ruleColor.withOpacity(0.8),
                fontSize: 11,
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2E),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: const Color(0xFF2D2D3F)),
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Not matching',
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
