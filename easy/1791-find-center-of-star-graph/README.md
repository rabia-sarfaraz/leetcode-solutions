# Find Center of Star Graph

![Difficulty](https://img.shields.io/badge/Difficulty-Easy-green)

## Problem

There is an undirected **star** graph consisting of `n` nodes labeled from `1` to `n`. A star graph is a graph where there is one **center** node and **exactly** `n - 1` edges that connect the center node with every other node.

You are given a 2D integer array `edges` where each `edges[i] = [ui, vi]` indicates that there is an edge between the nodes `ui` and `vi`. Return the center of the given star graph.

 

Original
Dart
**Example 1:**

```
Input: edges = [[1,2],[2,3],[4,2]]
Output: 2
Explanation: As shown in the figure above, node 2 is connected to every other node, so 2 is the center.

```

**Example 2:**

```
Input: edges = [[1,2],[5,1],[1,3],[1,4]]
Output: 1

```

 

**Constraints:**

- 3 <= n <= 105
- edges.length == n - 1
- edges[i].length == 2
- 1 <= ui, vi <= n
- ui != vi
- The given edges represent a valid star graph.

## Solution

**Language:** dart  
**Runtime:** 0 ms (beats 100.00%)  
**Memory:** 244.4 MB (beats 100.00%)  
**Submitted:** 2026-12-31T04:56:08.252Z  

```dart
class Solution {
  int findCenter(List<List<int>> edges) {
    final int u0 = edges[0][0];
    final int v0 = edges[0][1];
    final int u1 = edges[1][0];
    final int v1 = edges[1][1];

    if (u0 == u1 || u0 == v1) {
      return u0;
    }
    return v0;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/find-center-of-star-graph/)