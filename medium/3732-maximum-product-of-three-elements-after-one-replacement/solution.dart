class Solution {
  int maxProduct(List<int> nums) {
    const int limit = 100000;

    int max1 = -1 << 60, max2 = -1 << 60, max3 = -1 << 60;
    int min1 = 1 << 60, min2 = 1 << 60;

    for (int x in nums) {
      if (x >= max1) {
        max3 = max2;
        max2 = max1;
        max1 = x;
      } else if (x >= max2) {
        max3 = max2;
        max2 = x;
      } else if (x > max3) {
        max3 = x;
      }

      if (x <= min1) {
        min2 = min1;
        min1 = x;
      } else if (x < min2) {
        min2 = x;
      }
    }

    int maxPairAbs = (max1 * max2).abs();
    int minPairAbs = (min1 * min2).abs();
    int crossPairAbs = (min1 * max1).abs();

    int bestPairAbs = maxPairAbs;
    if (minPairAbs > bestPairAbs) bestPairAbs = minPairAbs;
    if (crossPairAbs > bestPairAbs) bestPairAbs = crossPairAbs;

    int ans = bestPairAbs * limit;

    int noReplace1 = max1 * max2 * max3;
    int noReplace2 = max1 * min1 * min2;
    if (noReplace1 > ans) ans = noReplace1;
    if (noReplace2 > ans) ans = noReplace2;

    return ans;
  }
}