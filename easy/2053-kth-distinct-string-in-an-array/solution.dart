class Solution {
  String kthDistinct(List<String> arr, int k) {
    final Map<String, int> freq = <String, int>{};

    for (final String s in arr) {
      freq[s] = (freq[s] ?? 0) + 1;
    }

    int count = 0;
    for (final String s in arr) {
      if (freq[s] == 1) {
        count++;
        if (count == k) {
          return s;
        }
      }
    }

    return '';
  }
}