class Solution {
  int secondHighest(String s) {
    int largest = -1;
    int secondLargest = -1;

    for (int i = 0; i < s.length; i++) {
      final int code = s.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        final int d = code - 48;
        if (d > largest) {
          secondLargest = largest;
          largest = d;
        } else if (d < largest && d > secondLargest) {
          secondLargest = d;
        }
      }
    }

    return secondLargest;
  }
}