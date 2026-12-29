class Solution {
  int maxProfit(int n, List<List<int>> edges, List<int> score) {
    final List<int> prereq = List<int>.filled(n, 0);
    for (final edge in edges) {
      final int u = edge[0];
      final int v = edge[1];
      prereq[v] |= (1 << u);
    }

    final int totalMasks = 1 << n;
    const int negInf = -1 << 60;

    final List<int> dp = List<int>.filled(totalMasks, negInf);
    dp[0] = 0;

    for (int mask = 0; mask < totalMasks; mask++) {
      final int curProfit = dp[mask];
      if (curProfit == negInf) continue;

      final int pos = _popCount(mask) + 1;

      for (int v = 0; v < n; v++) {
        if ((mask & (1 << v)) != 0) continue;
        if ((mask & prereq[v]) != prereq[v]) continue;

        final int nextMask = mask | (1 << v);
        final int candidate = curProfit + score[v] * pos;
        if (candidate > dp[nextMask]) {
          dp[nextMask] = candidate;
        }
      }
    }

    return dp[totalMasks - 1];
  }

  int _popCount(int x) {
    int count = 0;
    while (x != 0) {
      x &= x - 1;
      count++;
    }
    return count;
  }
}