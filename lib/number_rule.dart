enum NumberRule {
  none,
  odd,
  even,
  prime,
  fibonacci,
}

extension NumberRuleExtension on NumberRule {
  String get displayName {
    switch (this) {
      case NumberRule.none:
        return 'None';
      case NumberRule.odd:
        return 'Odd Numbers';
      case NumberRule.even:
        return 'Even Numbers';
      case NumberRule.prime:
        return 'Prime Numbers';
      case NumberRule.fibonacci:
        return 'Fibonacci';
    }
  }

  String get description {
    switch (this) {
      case NumberRule.none:
        return 'No highlighting';
      case NumberRule.odd:
        return 'Numbers not divisible by 2';
      case NumberRule.even:
        return 'Numbers divisible by 2';
      case NumberRule.prime:
        return 'Numbers divisible only by 1 and themselves';
      case NumberRule.fibonacci:
        return 'Numbers in the Fibonacci sequence';
    }
  }

  String get emoji {
    switch (this) {
      case NumberRule.none:
        return '✕';
      case NumberRule.odd:
        return '◑';
      case NumberRule.even:
        return '◐';
      case NumberRule.prime:
        return '★';
      case NumberRule.fibonacci:
        return '⬡';
    }
  }
}
