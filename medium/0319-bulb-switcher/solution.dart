import 'dart:math';

class Solution {
  int bulbSwitch(int n) {
    if (n <= 0) return 0;
    return sqrt(n).floor();
  }
}