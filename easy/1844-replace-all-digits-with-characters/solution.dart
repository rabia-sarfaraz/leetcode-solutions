class Solution {
  String replaceDigits(String s) {
    List<int> codes = List<int>.from(s.codeUnits);

    for (int i = 1; i < codes.length; i += 2) {
      int shiftAmount = codes[i] - 48; // '0' == 48
      codes[i] = codes[i - 1] + shiftAmount;
    }

    return String.fromCharCodes(codes);
  }
}