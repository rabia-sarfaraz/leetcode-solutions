# Sort Items by Groups Respecting Dependencies

![Difficulty](https://img.shields.io/badge/Difficulty-Hard-red)

## Problem

There are `n` items each belonging to zero or one of `m` groups where `group[i]` is the group that the `i`-th item belongs to and it's equal to `-1` if the `i`-th item belongs to no group. The items and the groups are zero indexed. A group can have no item belonging to it.

Return a sorted list of the items such that:

- The items that belong to the same group are next to each other in the sorted list.
- There are some relations between these items where beforeItems[i] is a list containing all the items that should come before the i-th item in the sorted array (to the left of the i-th item).

Return any solution if there is more than one solution and return an **empty list** if there is no solution.

 

Original
Dart
**Example 1:**

```
Input: n = 8, m = 2, group = [-1,-1,1,0,0,1,0,-1], beforeItems = [[],[6],[5],[6],[3,6],[],[],[]]
Output: [6,3,4,1,5,2,0,7]

```

**Example 2:**

```
Input: n = 8, m = 2, group = [-1,-1,1,0,0,1,0,-1], beforeItems = [[],[6],[5],[6],[3],[],[4],[]]
Output: []
Explanation: This is the same as example 1 except that 4 needs to be before 6 in the sorted list.

```

 

**Constraints:**

- 1 <= m <= n <= 3 * 104
- group.length == beforeItems.length == n
- -1 <= group[i] <= m - 1
- 0 <= beforeItems[i].length <= n - 1
- 0 <= beforeItems[i][j] <= n - 1
- i != beforeItems[i][j]
- beforeItems[i] does not contain duplicates elements.

## Solution

**Language:** dart  
**Runtime:** 98 ms (beats 33.33%)  
**Memory:** 204.2 MB (beats 33.33%)  
**Submitted:** 2026-12-03T04:38:42.749Z  

```dart
import 'dart:collection';

class Solution {
  List<int> sortItems(
    int n,
    int m,
    List<int> group,
    List<List<int>> beforeItems,
  ) {
    int nextGroup = m;
    for (int i = 0; i < n; i++) {
      if (group[i] == -1) {
        group[i] = nextGroup++;
      }
    }
    int totalGroups = nextGroup;

    // Item-level graph
    List<List<int>> itemAdj = List.generate(n, (_) => []);
    List<int> itemIndegree = List.filled(n, 0);

    // Group-level graph
    List<List<int>> groupAdj = List.generate(totalGroups, (_) => []);
    List<int> groupIndegree = List.filled(totalGroups, 0);
    List<Set<int>> groupEdges = List.generate(totalGroups, (_) => <int>{});

    for (int curr = 0; curr < n; curr++) {
      int currGroup = group[curr];
      for (int prev in beforeItems[curr]) {
        // Item dependency: prev -> curr
        itemAdj[prev].add(curr);
        itemIndegree[curr]++;

        // Group dependency: group[prev] -> group[curr]
        int prevGroup = group[prev];
        if (prevGroup != currGroup && groupEdges[prevGroup].add(currGroup)) {
          groupAdj[prevGroup].add(currGroup);
          groupIndegree[currGroup]++;
        }
      }
    }

    List<int> topoSort(List<List<int>> adj, List<int> indegree, int count) {
      Queue<int> q = Queue<int>();
      for (int i = 0; i < count; i++) {
        if (indegree[i] == 0) {
          q.add(i);
        }
      }

      List<int> order = [];
      while (q.isNotEmpty) {
        int u = q.removeFirst();
        order.add(u);
        for (int v in adj[u]) {
          indegree[v]--;
          if (indegree[v] == 0) {
            q.add(v);
          }
        }
      }

      return order.length == count ? order : [];
    }

    List<int> itemOrder = topoSort(itemAdj, itemIndegree, n);
    if (itemOrder.isEmpty) return [];

    List<int> groupOrder = topoSort(groupAdj, groupIndegree, totalGroups);
    if (groupOrder.isEmpty) return [];

    // Har group ke sorted items collect karein
    List<List<int>> groupedItems = List.generate(totalGroups, (_) => []);
    for (int item in itemOrder) {
      groupedItems[group[item]].add(item);
    }

    List<int> result = [];
    for (int g in groupOrder) {
      result.addAll(groupedItems[g]);
    }

    return result;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/sort-items-by-groups-respecting-dependencies/)