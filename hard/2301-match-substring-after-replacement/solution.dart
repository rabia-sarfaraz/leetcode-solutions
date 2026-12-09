class Solution {
  bool matchReplacement(String s, String sub, List<List<String>> mappings) {
    int n = s.length;
    int m = sub.length;
    if (m > n) return false;

    // 128 x 128 flat boolean lookup table: oldChar -> newChar
    List<bool> allowed = List.filled(128 * 128, false);

    for (int c = 0; c < 128; c++) {
      allowed[(c << 7) | c] = true;
    }

    for (var map in mappings) {
      int oldCode = map[0].codeUnitAt(0);
      int newCode = map[1].codeUnitAt(0);
      allowed[(oldCode << 7) | newCode] = true;
    }

    List<int> sCodes = s.codeUnits;
    List<int> subCodes = sub.codeUnits;

    for (int i = 0; i <= n - m; i++) {
      bool matched = true;
      for (int j = 0; j < m; j++) {
        if (!allowed[(subCodes[j] << 7) | sCodes[i + j]]) {
          matched = false;
          break;
        }
      }
      if (matched) return true;
    }

    return false;
  }
}