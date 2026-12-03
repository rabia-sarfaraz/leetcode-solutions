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