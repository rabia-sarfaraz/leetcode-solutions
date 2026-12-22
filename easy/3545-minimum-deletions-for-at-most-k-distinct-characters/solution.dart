class Solution {
  int minDeletion(String s, int k) {
    final List<int> freq = List<int>.filled(26, 0);
    for (int i = 0; i < s.length; i++) {
      freq[s.codeUnitAt(i) - 97] += 1; // 'a' == 97
    }

    final List<int> counts = <int>[];
    for (final int f in freq) {
      if (f > 0) counts.add(f);
    }

    final int distinct = counts.length;
    if (distinct <= k) return 0;

    counts.sort();

    int toRemove = distinct - k;
    int deletions = 0;
    for (int i = 0; i < toRemove; i++) {
      deletions += counts[i];
    }

    return deletions;
  }
}