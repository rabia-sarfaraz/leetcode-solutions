# Minimum Lights to Illuminate a Road

![Difficulty](https://img.shields.io/badge/Difficulty-Medium-yellow)

## Problem

You are given an integer array `lights` of length `n`, representing positions 0 through `n - 1` on a road.

For each position `i`:

- If lights[i] = v, where v > 0, there is a working bulb at position i that illuminates every position from max(0, i - v) to min(n - 1, i + v), inclusive.
- If lights[i] = 0, there is no working bulb at position i.

A position is **visible** if it is illuminated by **at least** one working bulb.

You may install **additional** bulbs at **any** positions. Each additional bulb installed at position `j` **illuminates** positions from `max(0, j - 1)` to `min(n - 1, j + 1)`, inclusive.

Return the minimum number of additional bulbs required to make **every** position on the road visible.

 

Original
Dart
**Example 1:**

**Input:** lights = [0,0,0,0]

**Output:** 2

**Explanation:**

One optimal placement is:

- Install an additional bulb at position 1, illuminating positions [0, 1, 2].
- Install an additional bulb at position 3, illuminating positions [2, 3].

Therefore, the minimum number of additional bulbs required is 2.

**Example 2:**

**Input:** lights = [0,0,0,2,0]

**Output:** 1

**Explanation:**

- Since lights[3] = 2, the working bulb at position 3 illuminates positions [1, 2, 3, 4].
- Installing an additional bulb at position 1 illuminates positions [0, 1, 2], making every position visible.
- Therefore, the minimum number of additional bulbs required is 1.

 

**Constraints:**

- 1 <= n == lights.length <= 105
- 0 <= lights[i] <= n

## Solution

**Language:** dart  
**Runtime:** 40 ms (beats 100.00%)  
**Memory:** 201.4 MB (beats 100.00%)  
**Submitted:** 2026-12-28T04:50:50.349Z  

```dart
class Solution {
  int minLights(List<int> lights) {
    final int n = lights.length;
    final List<bool> covered = List<bool>.filled(n, false);

    // Mark all positions covered by working bulbs using difference array
    final List<int> diff = List<int>.filled(n + 1, 0);
    for (int i = 0; i < n; i++) {
      final int v = lights[i];
      if (v > 0) {
        final int l = i - v < 0 ? 0 : i - v;
        final int r = i + v >= n ? n - 1 : i + v;
        diff[l] += 1;
        diff[r + 1] -= 1;
      }
    }

    int cur = 0;
    for (int i = 0; i < n; i++) {
      cur += diff[i];
      if (cur > 0) {
        covered[i] = true;
      }
    }

    // Greedily cover remaining uncovered gaps; each bulb at j covers [j-1, j+1] (width 3)
    int added = 0;
    int i = 0;
    while (i < n) {
      if (covered[i]) {
        i++;
        continue;
      }
      // Place an additional bulb at i + 1 (or n - 1 if at end) to cover up to i + 2
      added++;
      i += 3;
    }

    return added;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/minimum-lights-to-illuminate-a-road/)