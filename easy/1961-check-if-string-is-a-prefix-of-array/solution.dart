class Solution {
  bool isPrefixString(String s, List<String> words) {
    final StringBuffer current = StringBuffer();

    for (final String word in words) {
      current.write(word);

      if (current.length == s.length) {
        return current.toString() == s;
      }

      if (current.length > s.length) {
        return false;
      }
    }

    return false;
  }
}