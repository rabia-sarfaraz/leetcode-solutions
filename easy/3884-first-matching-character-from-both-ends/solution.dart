class Solution {
  int firstMatchingIndex(String s) {
    int n = s.length;
    for (int i = 0; i <= n ~/ 2; i++) {
      if (s.codeUnitAt(i) == s.codeUnitAt(n - i - 1)) {
        return i;
      }
    }
    return -1;
  }
}