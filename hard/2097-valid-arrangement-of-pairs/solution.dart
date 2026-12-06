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