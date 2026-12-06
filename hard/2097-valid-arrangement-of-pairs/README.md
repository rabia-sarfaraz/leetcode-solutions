# Valid Arrangement of Pairs

![Difficulty](https://img.shields.io/badge/Difficulty-Hard-red)

## Problem

You are given a **0-indexed** 2D integer array `pairs` where `pairs[i] = [starti, endi]`. An arrangement of `pairs` is **valid** if for every index `i` where `1 <= i < pairs.length`, we have `endi-1 == starti`.

Return ***any** valid arrangement of *`pairs`.

**Note:** The inputs will be generated such that there exists a valid arrangement of `pairs`.

 

Original
Dart
**Example 1:**

```
Input: pairs = [[5,1],[4,5],[11,9],[9,4]]
Output: [[11,9],[9,4],[4,5],[5,1]]
Explanation:
This is a valid arrangement since endi-1 always equals starti.
end0 = 9 == 9 = start1 
end1 = 4 == 4 = start2
end2 = 5 == 5 = start3

```

**Example 2:**

```
Input: pairs = [[1,3],[3,2],[2,1]]
Output: [[1,3],[3,2],[2,1]]
Explanation:
This is a valid arrangement since endi-1 always equals starti.
end0 = 3 == 3 = start1
end1 = 2 == 2 = start2
The arrangements [[2,1],[1,3],[3,2]] and [[3,2],[2,1],[1,3]] are also valid.

```

**Example 3:**

```
Input: pairs = [[1,2],[1,3],[2,1]]
Output: [[1,2],[2,1],[1,3]]
Explanation:
This is a valid arrangement since endi-1 always equals starti.
end0 = 2 == 2 = start1
end1 = 1 == 1 = start2

```

 

**Constraints:**

- 1 <= pairs.length <= 105
- pairs[i].length == 2
- 0 <= starti, endi <= 109
- starti != endi
- No two pairs are exactly the same.
- There exists a valid arrangement of pairs.

## Solution

**Language:** dart  
**Runtime:** 386 ms (beats 25.00%)  
**Memory:** 255.2 MB (beats 100.00%)  
**Submitted:** 2026-12-06T07:36:07.829Z  

```dart
class Solution {
  List<List<int>> validArrangement(List<List<int>> pairs) {
    Map<int, List<int>> adj = {};
    Map<int, int> outDeg = {};
    Map<int, int> inDeg = {};

    for (var p in pairs) {
      int u = p[0];
      int v = p[1];
      adj.putIfAbsent(u, () => []).add(v);
      outDeg[u] = (outDeg[u] ?? 0) + 1;
      inDeg[v] = (inDeg[v] ?? 0) + 1;
    }

    int start = pairs[0][0];
    for (var u in outDeg.keys) {
      int outVal = outDeg[u] ?? 0;
      int inVal = inDeg[u] ?? 0;
      if (outVal - inVal == 1) {
        start = u;
        break;
      }
    }

    // Iterative Hierholzer's algorithm (recursion depth issue se bachne ke liye)
    List<int> stack = [start];
    List<int> postOrder = [];

    while (stack.isNotEmpty) {
      int curr = stack.last;
      List<int>? neighbors = adj[curr];
      if (neighbors != null && neighbors.isNotEmpty) {
        int next = neighbors.removeLast();
        stack.add(next);
      } else {
        postOrder.add(stack.removeLast());
      }
    }

    List<List<int>> result = List.generate(pairs.length, (_) => [0, 0]);
    int idx = 0;
    for (int i = postOrder.length - 1; i > 0; i--) {
      result[idx][0] = postOrder[i];
      result[idx][1] = postOrder[i - 1];
      idx++;
    }

    return result;
  }
}
```

---

[View on LeetCode](https://leetcode.com/problems/valid-arrangement-of-pairs/)