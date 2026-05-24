/// Pure algorithm utilities — no Flutter/state dependencies.
/// All methods are static and side-effect-free for easy testing.
class NumberAlgorithms {
  NumberAlgorithms._();

  // Precomputed at class-load time for O(1) Fibonacci lookup.
  // Fibonacci values ≤ 100: 1,1,2,3,5,8,13,21,34,55,89
  static final Set<int> _fibSet = _buildFibSet();

  static Set<int> _buildFibSet() {
    final set = <int>{};
    int a = 1, b = 1;
    while (a <= 100) {
      set.add(a);
      final next = a + b;
      a = b;
      b = next;
    }
    return Set.unmodifiable(set);
  }

  static bool isOdd(int n) => n % 2 != 0;

  static bool isEven(int n) => n % 2 == 0;

  /// O(√n) primality test — safe for all positive integers.
  static bool isPrime(int n) {
    if (n < 2) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;
    for (int i = 3; i * i <= n; i += 2) {
      if (n % i == 0) return false;
    }
    return true;
  }

  /// O(1) lookup against the precomputed Fibonacci set.
  static bool isFibonacci(int n) => _fibSet.contains(n);
}
