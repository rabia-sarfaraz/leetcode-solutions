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