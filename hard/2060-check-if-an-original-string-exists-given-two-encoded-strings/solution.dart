class Solution {
  bool possiblyEquals(String s1, String s2) {
    final int n1 = s1.length;
    final int n2 = s2.length;
    final Set<int> visited = <int>{};

    bool isDigit(int code) => code >= 48 && code <= 57;

    bool dfs(int i, int j, int diff) {
      if (i == n1 && j == n2) {
        return diff == 0;
      }

      // Encode state (i, j, diff + 1000) into a single int key
      final int key = ((i * 45 + j) * 2048) + (diff + 1024);
      if (visited.contains(key)) {
        return false;
      }
      visited.add(key);

      // 1. Expand digits in s1
      if (i < n1 && isDigit(s1.codeUnitAt(i))) {
        int val = 0;
        int k = i;
        while (k < n1 && isDigit(s1.codeUnitAt(k))) {
          val = val * 10 + (s1.codeUnitAt(k) - 48);
          if (dfs(k + 1, j, diff + val)) return true;
          k++;
        }
        return false;
      }

      // 2. Expand digits in s2
      if (j < n2 && isDigit(s2.codeUnitAt(j))) {
        int val = 0;
        int k = j;
        while (k < n2 && isDigit(s2.codeUnitAt(k))) {
          val = val * 10 + (s2.codeUnitAt(k) - 48);
          if (dfs(i, k + 1, diff - val)) return true;
          k++;
        }
        return false;
      }

      // 3. Both current characters are letters (or one string ended)
      if (diff > 0) {
        if (j < n2 && dfs(i, j + 1, diff - 1)) return true;
      } else if (diff < 0) {
        if (i < n1 && dfs(i + 1, j, diff + 1)) return true;
      } else {
        if (i < n1 && j < n2 && s1.codeUnitAt(i) == s2.codeUnitAt(j)) {
          if (dfs(i + 1, j + 1, 0)) return true;
        }
      }

      return false;
    }

    return dfs(0, 0, 0);
  }
}