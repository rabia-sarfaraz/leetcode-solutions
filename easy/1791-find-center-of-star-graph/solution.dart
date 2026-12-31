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