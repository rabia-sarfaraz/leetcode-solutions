# Sum of Subarray Ranges

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given an integer array `nums`. The **range** of a subarray of `nums` is the difference between the largest and smallest element in the subarray.

Return *the **sum of all** subarray ranges of *`nums`*.*

A subarray is a contiguous **non-empty** sequence of elements within an array.

 

Original
Dart
**Example 1:**

```
Input: nums = [1,2,3]
Output: 4
Explanation: The 6 subarrays of nums are the following:
[1], range = largest - smallest = 1 - 1 = 0 
[2], range = 2 - 2 = 0
[3], range = 3 - 3 = 0
[1,2], range = 2 - 1 = 1
[2,3], range = 3 - 2 = 1
[1,2,3], range = 3 - 1 = 2
So the sum of all ranges is 0 + 0 + 0 + 1 + 1 + 2 = 4.
```

**Example 2:**

```
Input: nums = [1,3,3]
Output: 4
Explanation: The 6 subarrays of nums are the following:
[1], range = largest - smallest = 1 - 1 = 0
[3], range = 3 - 3 = 0
[3], range = 3 - 3 = 0
[1,3], range = 3 - 1 = 2
[3,3], range = 3 - 3 = 0
[1,3,3], range = 3 - 1 = 2
So the sum of all ranges is 0 + 0 + 0 + 2 + 0 + 2 = 4.

```

**Example 3:**

```
Input: nums = [4,-2,-3,4,1]
Output: 59
Explanation: The sum of all subarray ranges of nums is 59.

```

 

**Constraints:**

- 1 <= nums.length <= 1000
- -109 <= nums[i] <= 109

 

**Follow-up:** Could you find a solution with `O(n)` time complexity?

## Solution

**Language:** dart  
**Runtime:** 7 ms (beats 100.00%)  
**Memory:** 178.4 MB (beats 100.00%)  
**Submitted:** 2026-12-20T13:45:31.498Z  

```dart
class Solution {
  int subArrayRanges(List<int> nums) {
    int n = nums.length;
    if (n <= 1) return 0;

    int sumMax = _sumExtremes(nums, isMax: true);
    int sumMin = _sumExtremes(nums, isMax: false);

    return sumMax - sumMin;
  }

  int _sumExtremes(List<int> nums, {required bool isMax}) {
    int n = nums.length;
    List<int> prev = List.filled(n, -1);
    List<int> next = List.filled(n, n);
    List<int> stack = [];

    // Previous strict extreme (PGE for max, PLE for min)
    for (int i = 0; i < n; i++) {
      while (stack.isNotEmpty) {
        int top = stack.last;
        bool shouldPop = isMax ? nums[top] <= nums[i] : nums[top] >= nums[i];
        if (shouldPop) {
          stack.removeLast();
        } else {
          break;
        }
      }
      prev[i] = stack.isEmpty ? -1 : stack.last;
      stack.add(i);
    }

    stack.clear();

    // Next non-strict extreme (NGE for max, NLE for min) to avoid duplicate counting
    for (int i = n - 1; i >= 0; i--) {
      while (stack.isNotEmpty) {
        int top = stack.last;
        bool shouldPop = isMax ? nums[top] < nums[i] : nums[top] > nums[i];
        if (shouldPop) {
          stack.removeLast();
        } else {
          break;
        }
      }
      next[i] = stack.isEmpty ? n : stack.last;
      stack.add(i);
    }

    int total = 0;
    for (int i = 0; i < n; i++) {
      int leftCount = i - prev[i];
      int rightCount = next[i] - i;
      total += nums[i] * leftCount * rightCount;
    }

    return total;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/sum-of-subarray-ranges/)