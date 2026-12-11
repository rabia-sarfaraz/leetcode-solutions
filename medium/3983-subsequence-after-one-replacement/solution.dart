class Solution {
  bool canMakeSubsequence(String s, String t) {
    int n = s.length;
    int m = t.length;
    if (n > m) return false;

    List<int> sCodes = s.codeUnits;
    List<int> tCodes = t.codeUnits;

    List<int> pref = List.filled(n, -1);
    int tIdx = 0;
    for (int i = 0; i < n; i++) {
      while (tIdx < m && tCodes[tIdx] != sCodes[i]) {
        tIdx++;
      }
      if (tIdx < m) {
        pref[i] = tIdx;
        tIdx++;
      } else {
        break;
      }
    }

    if (pref[n - 1] != -1) return true;

    List<int> suff = List.filled(n, m);
    tIdx = m - 1;
    for (int i = n - 1; i >= 0; i--) {
      while (tIdx >= 0 && tCodes[tIdx] != sCodes[i]) {
        tIdx--;
      }
      if (tIdx >= 0) {
        suff[i] = tIdx;
        tIdx--;
      } else {
        break;
      }
    }

    for (int k = 0; k < n; k++) {
      int leftEnd = (k == 0) ? -1 : pref[k - 1];
      int rightStart = (k == n - 1) ? m : suff[k + 1];

      if ((k == 0 || leftEnd != -1) && (k == n - 1 || rightStart != m)) {
        if (leftEnd + 1 < rightStart) {
          return true;
        }
      }
    }

    return false;
  }
}