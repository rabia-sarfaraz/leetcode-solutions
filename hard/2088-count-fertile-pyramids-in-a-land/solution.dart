class Solution {
  int countPyramids(List<List<int>> grid) {
    int m = grid.length;
    int n = grid[0].length;
    int total = 0;

    // 1. Normal pyramids: apex (r, c), expands downward to r + 1
    List<List<int>> dp = List.generate(m, (_) => List.filled(n, 0));
    for (int r = m - 1; r >= 0; r--) {
      for (int c = 0; c < n; c++) {
        if (grid[r][c] == 1) {
          if (r + 1 < m && c > 0 && c + 1 < n) {
            int downLeft = dp[r + 1][c - 1];
            int downMid = dp[r + 1][c];
            int downRight = dp[r + 1][c + 1];

            int minSide = downLeft < downMid ? downLeft : downMid;
            if (downRight < minSide) minSide = downRight;

            dp[r][c] = 1 + minSide;
          } else {
            dp[r][c] = 1;
          }
          if (dp[r][c] > 1) {
            total += dp[r][c] - 1;
          }
        }
      }
    }

    // 2. Inverse pyramids: apex (r, c), expands upward to r - 1
    List<List<int>> inv = List.generate(m, (_) => List.filled(n, 0));
    for (int r = 0; r < m; r++) {
      for (int c = 0; c < n; c++) {
        if (grid[r][c] == 1) {
          if (r > 0 && c > 0 && c + 1 < n) {
            int upLeft = inv[r - 1][c - 1];
            int upMid = inv[r - 1][c];
            int upRight = inv[r - 1][c + 1];

            int minSide = upLeft < upMid ? upLeft : upMid;
            if (upRight < minSide) minSide = upRight;

            inv[r][c] = 1 + minSide;
          } else {
            inv[r][c] = 1;
          }
          if (inv[r][c] > 1) {
            total += inv[r][c] - 1;
          }
        }
      }
    }

    return total;
  }
}