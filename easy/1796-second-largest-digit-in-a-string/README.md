# Second Largest Digit in a String

![Difficulty](https://img.shields.io/badge/Difficulty-Easy-green)

## Problem

Given an alphanumeric string `s`, return *the **second largest** numerical digit that appears in *`s`*, or *`-1`* if it does not exist*.

An **alphanumeric** string is a string consisting of lowercase English letters and digits.

 

Original
Dart
**Example 1:**

```
Input: s = "dfa12321afd"
Output: 2
Explanation: The digits that appear in s are [1, 2, 3]. The second largest digit is 2.

```

**Example 2:**

```
Input: s = "abc1111"
Output: -1
Explanation: The digits that appear in s are [1]. There is no second largest digit. 

```

 

**Constraints:**

- 1 <= s.length <= 500
- s consists of only lowercase English letters and digits.

## Solution

**Language:** dart  
**Runtime:** 0 ms (beats 100.00%)  
**Memory:** 179.6 MB (beats 100.00%)  
**Submitted:** 2027-01-02T03:27:15.782Z  

```dart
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
```

---

[View on LeetCode](https://leetcode.com/problems/second-largest-digit-in-a-string/)