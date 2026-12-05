class Solution {
  String resultingString(String s) {
    List<int> stack = [];

    bool isConsecutive(int a, int b) {
      int diff = (a - b).abs();
      return diff == 1 || diff == 25;
    }

    for (int i = 0; i < s.length; i++) {
      int ch = s.codeUnitAt(i);
      if (stack.isNotEmpty && isConsecutive(stack.last, ch)) {
        stack.removeLast();
      } else {
        stack.add(ch);
      }
    }

    return String.fromCharCodes(stack);
  }
}