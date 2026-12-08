# Minimum Average Difference

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given a **0-indexed** integer array `nums` of length `n`.

The **average difference** of the index `i` is the **absolute** **difference** between the average of the **first** `i + 1` elements of `nums` and the average of the **last** `n - i - 1` elements. Both averages should be **rounded down** to the nearest integer.

Return* the index with the **minimum average difference***. If there are multiple such indices, return the **smallest** one.

**Note:**

- The absolute difference of two numbers is the absolute value of their difference.
- The average of n elements is the sum of the n elements divided (integer division) by n.
- The average of 0 elements is considered to be 0.

 

Original
Dart
**Example 1:**

```
Input: nums = [2,5,3,9,5,3]
Output: 3
Explanation:
- The average difference of index 0 is: |2 / 1 - (5 + 3 + 9 + 5 + 3) / 5| = |2 / 1 - 25 / 5| = |2 - 5| = 3.
- The average difference of index 1 is: |(2 + 5) / 2 - (3 + 9 + 5 + 3) / 4| = |7 / 2 - 20 / 4| = |3 - 5| = 2.
- The average difference of index 2 is: |(2 + 5 + 3) / 3 - (9 + 5 + 3) / 3| = |10 / 3 - 17 / 3| = |3 - 5| = 2.
- The average difference of index 3 is: |(2 + 5 + 3 + 9) / 4 - (5 + 3) / 2| = |19 / 4 - 8 / 2| = |4 - 4| = 0.
- The average difference of index 4 is: |(2 + 5 + 3 + 9 + 5) / 5 - 3 / 1| = |24 / 5 - 3 / 1| = |4 - 3| = 1.
- The average difference of index 5 is: |(2 + 5 + 3 + 9 + 5 + 3) / 6 - 0| = |27 / 6 - 0| = |4 - 0| = 4.
The average difference of index 3 is the minimum average difference so return 3.

```

**Example 2:**

```
Input: nums = [0]
Output: 0
Explanation:
The only index is 0 so return 0.
The average difference of index 0 is: |0 / 1 - 0| = |0 - 0| = 0.

```

 

**Constraints:**

- 1 <= nums.length <= 105
- 0 <= nums[i] <= 105

## Solution

**Language:** dart  
**Runtime:** 13 ms (beats 100.00%)  
**Memory:** 195.6 MB (beats 100.00%)  
**Submitted:** 2026-12-08T04:51:59.556Z  

```dart
class Solution {
  int minimumAverageDifference(List<int> nums) {
    int n = nums.length;
    int totalSum = 0;
    for (int x in nums) {
      totalSum += x;
    }

    int leftSum = 0;
    int minDiff = 1 << 60;
    int bestIndex = 0;

    for (int i = 0; i < n; i++) {
      leftSum += nums[i];
      int leftCount = i + 1;
      int leftAvg = leftSum ~/ leftCount;

      int rightCount = n - i - 1;
      int rightAvg = rightCount == 0
          ? 0
          : (totalSum - leftSum) ~/ rightCount;

      int diff = (leftAvg - rightAvg).abs();
      if (diff < minDiff) {
        minDiff = diff;
        bestIndex = i;
      }
    }

    return bestIndex;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/minimum-average-difference/)