# Maximum Product of Three Elements After One Replacement

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given an integer array `nums`.

You **must** replace **exactly one** element in the array with **any** integer value in the range `[-105, 105]` (inclusive).

After performing this single replacement, determine the **maximum possible product** of **any three** elements at **distinct indices** from the modified array.

Return an integer denoting the **maximum product** achievable.

 

Original
Dart
**Example 1:**

**Input:** nums = [-5,7,0]

**Output:** 3500000

**Explanation:**

Replacing 0 with -105 gives the array `[-5, 7, -105]`, which has a product `(-5) * 7 * (-105) = 3500000`. The maximum product is 3500000.

**Example 2:**

**Input:** nums = [-4,-2,-1,-3]

**Output:** 1200000

**Explanation:**

Two ways to achieve the maximum product include:

- [-4, -2, -3] → replace -2 with 105 → product = (-4) * 105 * (-3) = 1200000.
- [-4, -1, -3] → replace -1 with 105 → product = (-4) * 105 * (-3) = 1200000.
The maximum product is 1200000.

**Example 3:**

**Input:** nums = [0,10,0]

**Output:** 0

**Explanation:**

There is no way to replace an element with another integer and not have a 0 in the array. Hence, the product of all three elements will always be 0, and the maximum product is 0.

 

**Constraints:**

- 3 <= nums.length <= 105
- -105 <= nums[i] <= 105

## Solution

**Language:** dart  
**Runtime:** 3 ms (beats 100.00%)  
**Memory:** 205.6 MB (beats 100.00%)  
**Submitted:** 2026-12-12T04:02:28.041Z  

```dart
class Solution {
  int maxProduct(List<int> nums) {
    const int limit = 100000;

    int max1 = -1 << 60, max2 = -1 << 60, max3 = -1 << 60;
    int min1 = 1 << 60, min2 = 1 << 60;

    for (int x in nums) {
      if (x >= max1) {
        max3 = max2;
        max2 = max1;
        max1 = x;
      } else if (x >= max2) {
        max3 = max2;
        max2 = x;
      } else if (x > max3) {
        max3 = x;
      }

      if (x <= min1) {
        min2 = min1;
        min1 = x;
      } else if (x < min2) {
        min2 = x;
      }
    }

    int maxPairAbs = (max1 * max2).abs();
    int minPairAbs = (min1 * min2).abs();
    int crossPairAbs = (min1 * max1).abs();

    int bestPairAbs = maxPairAbs;
    if (minPairAbs > bestPairAbs) bestPairAbs = minPairAbs;
    if (crossPairAbs > bestPairAbs) bestPairAbs = crossPairAbs;

    int ans = bestPairAbs * limit;

    int noReplace1 = max1 * max2 * max3;
    int noReplace2 = max1 * min1 * min2;
    if (noReplace1 > ans) ans = noReplace1;
    if (noReplace2 > ans) ans = noReplace2;

    return ans;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/maximum-product-of-three-elements-after-one-replacement/)