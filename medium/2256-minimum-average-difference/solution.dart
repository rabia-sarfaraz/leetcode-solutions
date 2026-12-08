class Solution {
  int minimumAverageDifference(List<int> nums) {
    int n = nums.length;
    int totalSum = 0;
    for (int x in nums) {
      totalSum += x;
    }

    int leftSum = 0;
    int minDiff = 1 << 60;
    int bestIndex = 0;

    for (int i = 0; i < n; i++) {
      leftSum += nums[i];
      int leftCount = i + 1;
      int leftAvg = leftSum ~/ leftCount;

      int rightCount = n - i - 1;
      int rightAvg = rightCount == 0
          ? 0
          : (totalSum - leftSum) ~/ rightCount;

      int diff = (leftAvg - rightAvg).abs();
      if (diff < minDiff) {
        minDiff = diff;
        bestIndex = i;
      }
    }

    return bestIndex;
  }
}