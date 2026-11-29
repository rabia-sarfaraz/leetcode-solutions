class Solution {
  List<bool> friendRequests(
    int n,
    List<List<int>> restrictions,
    List<List<int>> requests,
  ) {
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

    List<bool> ans = List.filled(requests.length, false);

    for (int j = 0; j < requests.length; j++) {
      int ru = find(requests[j][0]);
      int rv = find(requests[j][1]);

      if (ru == rv) {
        ans[j] = true;
        continue;
      }

      bool allowed = true;
      for (var r in restrictions) {
        int rx = find(r[0]);
        int ry = find(r[1]);

        if ((rx == ru && ry == rv) || (rx == rv && ry == ru)) {
          allowed = false;
          break;
        }
      }

      if (allowed) {
        union(ru, rv);
        ans[j] = true;
      } else {
        ans[j] = false;
      }
    }

    return ans;
  }
}