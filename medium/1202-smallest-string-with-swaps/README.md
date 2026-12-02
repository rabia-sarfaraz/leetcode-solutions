# Smallest String With Swaps

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given a string `s`, and an array of pairs of indices in the string `pairs` where `pairs[i] = [a, b]` indicates 2 indices(0-indexed) of the string.

You can swap the characters at any pair of indices in the given `pairs` **any number of times**.

Return the lexicographically smallest string that `s` can be changed to after using the swaps.

 

Original
Dart
**Example 1:**

```
Input: s = "dcab", pairs = [[0,3],[1,2]]
Output: "bacd"
Explaination: 
Swap s[0] and s[3], s = "bcad"
Swap s[1] and s[2], s = "bacd"

```

**Example 2:**

```
Input: s = "dcab", pairs = [[0,3],[1,2],[0,2]]
Output: "abcd"
Explaination: 
Swap s[0] and s[3], s = "bcad"
Swap s[0] and s[2], s = "acbd"
Swap s[1] and s[2], s = "abcd"
```

**Example 3:**

```
Input: s = "cba", pairs = [[0,1],[1,2]]
Output: "abc"
Explaination: 
Swap s[0] and s[1], s = "bca"
Swap s[1] and s[2], s = "bac"
Swap s[0] and s[1], s = "abc"

```

 

**Constraints:**

- 1 <= s.length <= 10^5
- 0 <= pairs.length <= 10^5
- 0 <= pairs[i][0], pairs[i][1] < s.length
- s only contains lower case English letters.

## Solution

**Language:** dart  
**Runtime:** 87 ms (beats 100.00%)  
**Memory:** 207.3 MB (beats 100.00%)  
**Submitted:** 2026-12-02T09:19:19.013Z  

```dart
class Solution {
  String smallestStringWithSwaps(String s, List<List<int>> pairs) {
    int n = s.length;
    if (n <= 1 || pairs.isEmpty) return s;

    List<int> parent = List.generate(n, (i) => i);
    List<int> rank = List.filled(n, 0);

    int find(int x) {
      if (parent[x] != x) {
        parent[x] = find(parent[x]);
      }
      return parent[x];
    }

    void union(int a, int b) {
      int ra = find(a);
      int rb = find(b);
      if (ra == rb) return;
      if (rank[ra] < rank[rb]) {
        parent[ra] = rb;
      } else if (rank[ra] > rank[rb]) {
        parent[rb] = ra;
      } else {
        parent[rb] = ra;
        rank[ra]++;
      }
    }

    for (var pair in pairs) {
      union(pair[0], pair[1]);
    }

    Map<int, List<int>> compIndices = {};
    Map<int, List<int>> compChars = {};

    for (int i = 0; i < n; i++) {
      int root = find(i);
      compIndices.putIfAbsent(root, () => []).add(i);
      compChars.putIfAbsent(root, () => []).add(s.codeUnitAt(i));
    }

    List<int> result = List.filled(n, 0);

    for (var root in compIndices.keys) {
      List<int> indices = compIndices[root]!;
      List<int> chars = compChars[root]!;

      indices.sort();
      chars.sort();

      for (int i = 0; i < indices.length; i++) {
        result[indices[i]] = chars[i];
      }
    }

    return String.fromCharCodes(result);
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/smallest-string-with-swaps/)