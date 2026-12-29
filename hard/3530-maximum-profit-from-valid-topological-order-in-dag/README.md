# Maximum Profit from Valid Topological Order in DAG

![Difficulty](https://img.shields.io/badge/Difficulty-Hard-red)

## Problem

You are given a **Directed Acyclic Graph (DAG)** with `n` nodes labeled from `0` to `n - 1`, represented by a 2D array `edges`, where `edges[i] = [ui, vi]` indicates a directed edge from node `ui` to `vi`. Each node has an associated **score** given in an array `score`, where `score[i]` represents the score of node `i`.

You must process the nodes in a **valid topological order**. Each node is assigned a **1-based position** in the processing order.

The **profit** is calculated by summing up the product of each node's score and its position in the ordering.

Return the **maximum **possible profit achievable with an optimal topological order.

A **topological order** of a DAG is a linear ordering of its nodes such that for every directed edge `u → v`, node `u` comes before `v` in the ordering.

 

Original
Dart
**Example 1:**

**Input:** n = 2, edges = [[0,1]], score = [2,3]

**Output:** 8

**Explanation:**

Node 1 depends on node 0, so a valid order is `[0, 1]`.

Node	Processing Order	Score	Multiplier	Profit Calculation
0	1st	2	1	2 × 1 = 2
1	2nd	3	2	3 × 2 = 6

The maximum total profit achievable over all valid topological orders is `2 + 6 = 8`.

**Example 2:**

**Input:** n = 3, edges = [[0,1],[0,2]], score = [1,6,3]

**Output:** 25

**Explanation:**

Nodes 1 and 2 depend on node 0, so the most optimal valid order is `[0, 2, 1]`.

Node	Processing Order	Score	Multiplier	Profit Calculation
0	1st	1	1	1 × 1 = 1
2	2nd	3	2	3 × 2 = 6
1	3rd	6	3	6 × 3 = 18

The maximum total profit achievable over all valid topological orders is `1 + 6 + 18 = 25`.

 

**Constraints:**

- 1 <= n == score.length <= 22
- 1 <= score[i] <= 105
- 0 <= edges.length <= n * (n - 1) / 2
- edges[i] == [ui, vi] denotes a directed edge from ui to vi.
- 0 <= ui, vi < n
- ui != vi
- The input graph is guaranteed to be a DAG.
- There are no duplicate edges.

## Solution

**Language:** dart  
**Runtime:** 582 ms (beats 100.00%)  
**Memory:** 265.7 MB (beats 100.00%)  
**Submitted:** 2026-12-29T10:31:36.532Z  

```dart
class Solution {
  int maxProfit(int n, List<List<int>> edges, List<int> score) {
    final List<int> prereq = List<int>.filled(n, 0);
    for (final edge in edges) {
      final int u = edge[0];
      final int v = edge[1];
      prereq[v] |= (1 << u);
    }

    final int totalMasks = 1 << n;
    const int negInf = -1 << 60;

    final List<int> dp = List<int>.filled(totalMasks, negInf);
    dp[0] = 0;

    for (int mask = 0; mask < totalMasks; mask++) {
      final int curProfit = dp[mask];
      if (curProfit == negInf) continue;

      final int pos = _popCount(mask) + 1;

      for (int v = 0; v < n; v++) {
        if ((mask & (1 << v)) != 0) continue;
        if ((mask & prereq[v]) != prereq[v]) continue;

        final int nextMask = mask | (1 << v);
        final int candidate = curProfit + score[v] * pos;
        if (candidate > dp[nextMask]) {
          dp[nextMask] = candidate;
        }
      }
    }

    return dp[totalMasks - 1];
  }

  int _popCount(int x) {
    int count = 0;
    while (x != 0) {
      x &= x - 1;
      count++;
    }
    return count;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/maximum-profit-from-valid-topological-order-in-dag/)