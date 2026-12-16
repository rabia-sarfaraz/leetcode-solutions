# Longest Non-Decreasing Subarray After Replacing at Most One Element

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given an integer array `nums`.

You are allowed to replace **at most** one element in the array with any other integer value of your choice.

Return the length of the **longest non-decreasing subarray** that can be obtained after performing at most one replacement.

An array is said to be **non-decreasing** if each element is greater than or equal to its previous one (if it exists).

 

Original
Dart
**Example 1:**

**Input:** nums = [1,2,3,1,2]

**Output:** 4

**Explanation:**

Replacing `nums[3] = 1` with 3 gives the array [1, 2, 3, 3, 2].

The longest non-decreasing subarray is [1, 2, 3, 3], which has a length of 4.

**Example 2:**

**Input:** nums = [2,2,2,2,2]

**Output:** 5

**Explanation:**

All elements in `nums` are equal, so it is already non-decreasing and the entire `nums` forms a subarray of length 5.

 

**Constraints:**

- 1 <= nums.length <= 105
- -109 <= nums[i] <= 109​​​​​​​

## Solution

**Language:** dart  
**Runtime:** 36 ms (beats 100.00%)  
**Memory:** 207.2 MB (beats 100.00%)  
**Submitted:** 2026-12-16T05:46:02.867Z  

```dart
class Solution {
  int longestSubarray(List<int> nums) {
    int n = nums.length;
    if (n <= 2) return n;

    List<int> endLen = List.filled(n, 1);
    int ans = 1;
    for (int i = 1; i < n; i++) {
      if (nums[i - 1] <= nums[i]) {
        endLen[i] = endLen[i - 1] + 1;
      }
      if (endLen[i] > ans) ans = endLen[i];
    }

    List<int> startLen = List.filled(n, 1);
    for (int i = n - 2; i >= 0; i--) {
      if (nums[i] <= nums[i + 1]) {
        startLen[i] = startLen[i + 1] + 1;
      }
      if (startLen[i] > ans) ans = startLen[i];
    }

    for (int i = 0; i < n; i++) {
      int left = i > 0 ? endLen[i - 1] : 0;
      int right = i + 1 < n ? startLen[i + 1] : 0;

      // Replace nums[i] to extend left or right segment by 1
      if (left + 1 > ans) ans = left + 1;
      if (right + 1 > ans) ans = right + 1;

      // Bridge left and right if nums[i - 1] <= nums[i + 1]
      if (i > 0 && i + 1 < n && nums[i - 1] <= nums[i + 1]) {
        int bridged = left + 1 + right;
        if (bridged > ans) ans = bridged;
      }
    }

    return ans;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/longest-non-decreasing-subarray-after-replacing-at-most-one-element/)