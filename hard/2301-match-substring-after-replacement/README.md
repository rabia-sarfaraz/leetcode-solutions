# Match Substring After Replacement

![Difficulty](https://img.shields.io/badge/Difficulty-Hard-red)

## Problem

You are given two strings `s` and `sub`. You are also given a 2D character array `mappings` where `mappings[i] = [oldi, newi]` indicates that you may perform the following operation **any** number of times:

- Replace a character oldi of sub with newi.

Each character in `sub` **cannot** be replaced more than once.

Return `true`* if it is possible to make *`sub`* a substring of *`s`* by replacing zero or more characters according to *`mappings`. Otherwise, return `false`.

A **substring** is a contiguous non-empty sequence of characters within a string.

 

Original
Dart
**Example 1:**

```
Input: s = "fool3e7bar", sub = "leet", mappings = [["e","3"],["t","7"],["t","8"]]
Output: true
Explanation: Replace the first 'e' in sub with '3' and 't' in sub with '7'.
Now sub = "l3e7" is a substring of s, so we return true.
```

**Example 2:**

```
Input: s = "fooleetbar", sub = "f00l", mappings = [["o","0"]]
Output: false
Explanation: The string "f00l" is not a substring of s and no replacements can be made.
Note that we cannot replace '0' with 'o'.

```

**Example 3:**

```
Input: s = "Fool33tbaR", sub = "leetd", mappings = [["e","3"],["t","7"],["t","8"],["d","b"],["p","b"]]
Output: true
Explanation: Replace the first and second 'e' in sub with '3' and 'd' in sub with 'b'.
Now sub = "l33tb" is a substring of s, so we return true.

```

 

**Constraints:**

- 1 <= sub.length <= s.length <= 5000
- 0 <= mappings.length <= 1000
- mappings[i].length == 2
- oldi != newi
- s and sub consist of uppercase and lowercase English letters and digits.
- oldi and newi are either uppercase or lowercase English letters or digits.

## Solution

**Language:** dart  
**Runtime:** 101 ms (beats 100.00%)  
**Memory:** 178.1 MB (beats 100.00%)  
**Submitted:** 2026-12-09T03:53:07.945Z  

```dart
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
```

---

[View on LeetCode](https://leetcode.com/problems/match-substring-after-replacement/)