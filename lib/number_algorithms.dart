
import 'number_rule.dart';

class NumberAlgorithms {
  // Cache for computed sets — avoids recomputation on every rebuild
  static final Map<NumberRule, Set<int>> _cache = {};

  /// Returns the set of numbers (1–100) that match the given rule
  static Set<int> getMatchingNumbers(NumberRule rule) {
    if (_cache.containsKey(rule)) return _cache[rule]!;

    Set<int> result;
    switch (rule) {
      case NumberRule.none:
        result = {};
        break;
      case NumberRule.odd:
        result = _computeOdds();
        break;
      case NumberRule.even:
        result = _computeEvens();
        break;
      case NumberRule.prime:
        result = _computePrimes();
        break;
      case NumberRule.fibonacci:
        result = _computeFibonacci();
        break;
    }

    _cache[rule] = result;
    return result;
  }

  // --- Odd Numbers ---
  // A number is odd if it is not divisible by 2.
  // Time Complexity: O(n)
  static Set<int> _computeOdds() {
    final Set<int> odds = {};
    for (int i = 1; i <= 100; i++) {
      if (i % 2 != 0) odds.add(i);
    }
    return odds;
  }

  // --- Even Numbers ---
  // A number is even if it is divisible by 2.
  // Time Complexity: O(n)
  static Set<int> _computeEvens() {
    final Set<int> evens = {};
    for (int i = 1; i <= 100; i++) {
      if (i % 2 == 0) evens.add(i);
    }
    return evens;
  }

  // --- Prime Numbers (Sieve of Eratosthenes) ---
  // A prime is a number > 1 with no positive divisors other than 1 and itself.
  // We use the Sieve of Eratosthenes for O(n log log n) efficiency:
  //   1. Assume all numbers are prime.
  //   2. Starting from 2, mark all its multiples as not prime.
  //   3. Move to the next unmarked number and repeat.
  static Set<int> _computePrimes() {
    const int max = 100;
    // sieve[i] = true means i is prime
    final List<bool> sieve = List.filled(max + 1, true);
    sieve[0] = false;
    sieve[1] = false;

    for (int i = 2; i * i <= max; i++) {
      if (sieve[i]) {
        // Mark multiples of i as not prime
        for (int j = i * i; j <= max; j += i) {
          sieve[j] = false;
        }
      }
    }

    final Set<int> primes = {};
    for (int i = 2; i <= max; i++) {
      if (sieve[i]) primes.add(i);
    }
    return primes;
  }

  // --- Fibonacci Sequence ---
  // Fibonacci: F(1)=1, F(2)=1, F(n)=F(n-1)+F(n-2)
  // We generate Fibonacci numbers until they exceed 100.
  // Time Complexity: O(log n) — very fast since Fibonacci grows exponentially
  static Set<int> _computeFibonacci() {
    final Set<int> fibs = {};
    int a = 1, b = 1;
    while (a <= 100) {
      fibs.add(a);
      final int next = a + b;
      a = b;
      b = next;
    }
    return fibs;
  }

  /// Returns how many numbers match the current rule (for the stats display)
  static int countMatches(NumberRule rule) {
    return getMatchingNumbers(rule).length;
  }
}
