# Longest Arithmetic Sequence After Changing At Most One Element

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given an integer array `nums`.

A subarray is **arithmetic** if the difference between consecutive elements in the subarray is constant.

You can replace **at most one** element in `nums` with any **integer**. Then, you select an arithmetic subarray from `nums`.

Return an integer denoting the **maximum** length of the arithmetic subarray you can select.

 

Original
Dart
**Example 1:**

**Input:** nums = [9,7,5,10,1]

**Output:** 5

**Explanation:**

- Replace nums[3] = 10 with 3. The array becomes [9, 7, 5, 3, 1].
- Select the subarray [9, 7, 5, 3, 1], which is arithmetic because consecutive elements have a common difference of -2.

**Example 2:**

**Input:** nums = [1,2,6,7]

**Output:** 3

**Explanation:**

- Replace nums[0] = 1 with -2. The array becomes [-2, 2, 6, 7].
- Select the subarray [-2, 2, 6, 7], which is arithmetic because consecutive elements have a common difference of 4.

 

**Constraints:**

- 4 <= nums.length <= 105
- 1 <= nums[i] <= 105

## Solution

**Language:** dart  
**Runtime:** 140 ms (beats 100.00%)  
**Memory:** 214.8 MB (beats 100.00%)  
**Submitted:** 2026-12-17T05:11:25.458Z  

```dart
class Solution {
  int longestArithmetic(List<int> nums) {
    int n = nums.length;
    if (n <= 2) return n;

    // leftLen[i]: longest arithmetic subarray ending at i (no replacements)
    List<int> leftLen = List.filled(n, 2);
    leftLen[0] = 1;
    int ans = 2;

    for (int i = 2; i < n; i++) {
      if (nums[i] - nums[i - 1] == nums[i - 1] - nums[i - 2]) {
        leftLen[i] = leftLen[i - 1] + 1;
      } else {
        leftLen[i] = 2;
      }
      if (leftLen[i] > ans) ans = leftLen[i];
    }

    // rightLen[i]: longest arithmetic subarray starting at i (no replacements)
    List<int> rightLen = List.filled(n, 2);
    rightLen[n - 1] = 1;

    for (int i = n - 3; i >= 0; i--) {
      if (nums[i + 1] - nums[i] == nums[i + 2] - nums[i + 1]) {
        rightLen[i] = rightLen[i + 1] + 1;
      } else {
        rightLen[i] = 2;
      }
      if (rightLen[i] > ans) ans = rightLen[i];
    }

    // Extend any arithmetic subarray by 1 at either end via a single replacement
    for (int i = 0; i < n; i++) {
      if (i + 1 < n && leftLen[i] + 1 > ans) {
        ans = leftLen[i] + 1;
      }
      if (i > 0 && rightLen[i] + 1 > ans) {
        ans = rightLen[i] + 1;
      }
    }

    // Precompute consecutive identical difference streaks in O(n)
    // diffLeftCount[k]: count of indices j <= k-1 where nums[j+1] - nums[j] == nums[k] - nums[k-1]
    List<int> diffLeftCount = List.filled(n, 0);
    for (int i = 1; i < n; i++) {
      int d = nums[i] - nums[i - 1];
      if (i >= 2 && nums[i - 1] - nums[i - 2] == d) {
        diffLeftCount[i] = diffLeftCount[i - 1] + 1;
      } else {
        diffLeftCount[i] = 1;
      }
    }

    // diffRightCount[k]: count of indices j >= k where nums[j+1] - nums[j] == nums[k+1] - nums[k]
    List<int> diffRightCount = List.filled(n, 0);
    for (int i = n - 2; i >= 0; i--) {
      int d = nums[i + 1] - nums[i];
      if (i + 2 < n && nums[i + 2] - nums[i + 1] == d) {
        diffRightCount[i] = diffRightCount[i + 1] + 1;
      } else {
        diffRightCount[i] = 1;
      }
    }

    // O(1) bridge check across index i (1 <= i <= n - 2) by replacing nums[i]
    for (int i = 1; i <= n - 2; i++) {
      int span = nums[i + 1] - nums[i - 1];
      if (span % 2 == 0) {
        int d = span ~/ 2;

        int leftCount = 1;
        if (i - 1 >= 1 && nums[i - 1] - nums[i - 2] == d) {
          leftCount += diffLeftCount[i - 1];
        }

        int rightCount = 1;
        if (i + 1 <= n - 2 && nums[i + 2] - nums[i + 1] == d) {
          rightCount += diffRightCount[i + 1];
        }

        int totalBridged = leftCount + 1 + rightCount;
        if (totalBridged > ans) ans = totalBridged;
      }
    }

    return ans;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/longest-arithmetic-sequence-after-changing-at-most-one-element/)