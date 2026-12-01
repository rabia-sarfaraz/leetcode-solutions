# Ugly Number III

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

An **ugly number** is a positive integer that is divisible by `a`, `b`, or `c`.

Given four integers `n`, `a`, `b`, and `c`, return the `nth` **ugly number**.

 

Original
Dart
**Example 1:**

```
Input: n = 3, a = 2, b = 3, c = 5
Output: 4
Explanation: The ugly numbers are 2, 3, 4, 5, 6, 8, 9, 10... The 3rd is 4.

```

**Example 2:**

```
Input: n = 4, a = 2, b = 3, c = 4
Output: 6
Explanation: The ugly numbers are 2, 3, 4, 6, 8, 9, 10, 12... The 4th is 6.

```

**Example 3:**

```
Input: n = 5, a = 2, b = 11, c = 13
Output: 10
Explanation: The ugly numbers are 2, 4, 6, 8, 10, 11, 12, 13... The 5th is 10.

```

 

**Constraints:**

- 1 <= n, a, b, c <= 109
- 1 <= a * b * c <= 1018
- It is guaranteed that the result will be in range [1, 2 * 109].

## Solution

**Language:** dart  
**Runtime:** 0 ms (beats 100.00%)  
**Memory:** 174.1 MB (beats 100.00%)  
**Submitted:** 2026-12-01T07:57:49.254Z  

```dart
class Solution {
  int nthUglyNumber(int n, int a, int b, int c) {
    int gcd(int x, int y) {
      while (y != 0) {
        int t = x % y;
        x = y;
        y = t;
      }
      return x;
    }

    int lcm(int x, int y) {
      return (x ~/ gcd(x, y)) * y;
    }

    int ab = lcm(a, b);
    int bc = lcm(b, c);
    int ac = lcm(a, c);
    int abc = lcm(ab, c);

    int countUgly(int x) {
      return (x ~/ a) +
          (x ~/ b) +
          (x ~/ c) -
          (x ~/ ab) -
          (x ~/ bc) -
          (x ~/ ac) +
          (x ~/ abc);
    }

    int left = 1;
    int right = 2000000000;

    while (left < right) {
      int mid = left + ((right - left) >> 1);
      if (countUgly(mid) >= n) {
        right = mid;
      } else {
        left = mid + 1;
      }
    }

    return left;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/ugly-number-iii/)