# Subsequence After One Replacement

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given two strings `s` and `t` consisting of lowercase English letters.

You may choose **at most** one index in `s` and replace the character at that index with any lowercase English letter.

Return `true` if it is possible to make `s` a subsequence of `t`; otherwise, return `false`.

 

Original
Dart
**Example 1:**

**Input:** s = "cat", t = "chat"

**Output:** true

**Explanation:**

- Replace s[1] from 'a' to 'h'. The resulting string is "cht".
- "cht" is a subsequence of "chat" because we can match 'c', 'h', and 't' in order.

**Example 2:**

**Input:** s = "plane", t = "apple"

**Output:** false

**Explanation:**

- The characters 'p', 'l', and 'e' can be matched in t, but the remaining characters cannot be matched while preserving the required order.
- Even after replacing any one character in s, it is impossible to make s a subsequence of t.

 

**Constraints:**

- 1 <= s.length, t.length <= 105
- s and t consist only of lowercase English letters.

## Solution

**Language:** dart  
**Runtime:** 38 ms (beats 100.00%)  
**Memory:** 189.6 MB (beats 100.00%)  
**Submitted:** 2026-12-11T04:08:33.607Z  

```dart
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
```

---

[View on LeetCode](https://leetcode.com/problems/subsequence-after-one-replacement/)