class Solution {
  int minimumCost(List<int> nums, List<int> cost, int k) {
    int n = nums.length;

    List<int> prefNums = List.filled(n + 1, 0);
    List<int> prefCost = List.filled(n + 1, 0);
    for (int i = 0; i < n; i++) {
      prefNums[i + 1] = prefNums[i] + nums[i];
      prefCost[i + 1] = prefCost[i] + cost[i];
    }

    int totalCost = prefCost[n];
    const int inf = 1 << 60;

    // dp[i]: minimum cost to divide nums[i..n-1]
    List<int> dp = List.filled(n + 1, 0);
    dp[n] = 0;

    for (int i = n - 1; i >= 0; i--) {
      int best = inf;
      int baseCost = prefCost[i];
      int suffixPenalty = k * (totalCost - baseCost);

      for (int j = i; j < n; j++) {
        int segCost = prefNums[j + 1] * (prefCost[j + 1] - baseCost);
        int total = segCost + dp[j + 1];
        if (total < best) {
          best = total;
        }
      }

      dp[i] = best + suffixPenalty;
    }

    return dp[0];
  }
}