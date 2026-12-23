class Solution {
  int appealSum(String s) {
    final int n = s.length;
    final List<int> lastPos = List<int>.filled(26, -1);
    int totalAppeal = 0;

    for (int i = 0; i < n; i++) {
      final int ch = s.codeUnitAt(i) - 97; // 'a' == 97
      final int prev = lastPos[ch];
      totalAppeal += (i - prev) * (n - i);
      lastPos[ch] = i;
    }

    return totalAppeal;
  }
}