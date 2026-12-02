class Solution {
  String smallestStringWithSwaps(String s, List<List<int>> pairs) {
    int n = s.length;
    if (n <= 1 || pairs.isEmpty) return s;

    List<int> parent = List.generate(n, (i) => i);
    List<int> rank = List.filled(n, 0);

    int find(int x) {
      if (parent[x] != x) {
        parent[x] = find(parent[x]);
      }
      return parent[x];
    }

    void union(int a, int b) {
      int ra = find(a);
      int rb = find(b);
      if (ra == rb) return;
      if (rank[ra] < rank[rb]) {
        parent[ra] = rb;
      } else if (rank[ra] > rank[rb]) {
        parent[rb] = ra;
      } else {
        parent[rb] = ra;
        rank[ra]++;
      }
    }

    for (var pair in pairs) {
      union(pair[0], pair[1]);
    }

    Map<int, List<int>> compIndices = {};
    Map<int, List<int>> compChars = {};

    for (int i = 0; i < n; i++) {
      int root = find(i);
      compIndices.putIfAbsent(root, () => []).add(i);
      compChars.putIfAbsent(root, () => []).add(s.codeUnitAt(i));
    }

    List<int> result = List.filled(n, 0);

    for (var root in compIndices.keys) {
      List<int> indices = compIndices[root]!;
      List<int> chars = compChars[root]!;

      indices.sort();
      chars.sort();

      for (int i = 0; i < indices.length; i++) {
        result[indices[i]] = chars[i];
      }
    }

    return String.fromCharCodes(result);
  }
}