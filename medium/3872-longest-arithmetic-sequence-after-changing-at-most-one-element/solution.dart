class Solution {
  int longestArithmetic(List<int> nums) {
    int n = nums.length;
    if (n <= 2) return n;

    // leftLen[i]: longest arithmetic subarray ending at i (no replacements)
    List<int> leftLen = List.filled(n, 2);
    leftLen[0] = 1;
    int ans = 2;

    for (int i = 2; i < n; i++) {
      if (nums[i] - nums[i - 1] == nums[i - 1] - nums[i - 2]) {
        leftLen[i] = leftLen[i - 1] + 1;
      } else {
        leftLen[i] = 2;
      }
      if (leftLen[i] > ans) ans = leftLen[i];
    }

    // rightLen[i]: longest arithmetic subarray starting at i (no replacements)
    List<int> rightLen = List.filled(n, 2);
    rightLen[n - 1] = 1;

    for (int i = n - 3; i >= 0; i--) {
      if (nums[i + 1] - nums[i] == nums[i + 2] - nums[i + 1]) {
        rightLen[i] = rightLen[i + 1] + 1;
      } else {
        rightLen[i] = 2;
      }
      if (rightLen[i] > ans) ans = rightLen[i];
    }

    // Extend any arithmetic subarray by 1 at either end via a single replacement
    for (int i = 0; i < n; i++) {
      if (i + 1 < n && leftLen[i] + 1 > ans) {
        ans = leftLen[i] + 1;
      }
      if (i > 0 && rightLen[i] + 1 > ans) {
        ans = rightLen[i] + 1;
      }
    }

    // Precompute consecutive identical difference streaks in O(n)
    // diffLeftCount[k]: count of indices j <= k-1 where nums[j+1] - nums[j] == nums[k] - nums[k-1]
    List<int> diffLeftCount = List.filled(n, 0);
    for (int i = 1; i < n; i++) {
      int d = nums[i] - nums[i - 1];
      if (i >= 2 && nums[i - 1] - nums[i - 2] == d) {
        diffLeftCount[i] = diffLeftCount[i - 1] + 1;
      } else {
        diffLeftCount[i] = 1;
      }
    }

    // diffRightCount[k]: count of indices j >= k where nums[j+1] - nums[j] == nums[k+1] - nums[k]
    List<int> diffRightCount = List.filled(n, 0);
    for (int i = n - 2; i >= 0; i--) {
      int d = nums[i + 1] - nums[i];
      if (i + 2 < n && nums[i + 2] - nums[i + 1] == d) {
        diffRightCount[i] = diffRightCount[i + 1] + 1;
      } else {
        diffRightCount[i] = 1;
      }
    }

    // O(1) bridge check across index i (1 <= i <= n - 2) by replacing nums[i]
    for (int i = 1; i <= n - 2; i++) {
      int span = nums[i + 1] - nums[i - 1];
      if (span % 2 == 0) {
        int d = span ~/ 2;

        int leftCount = 1;
        if (i - 1 >= 1 && nums[i - 1] - nums[i - 2] == d) {
          leftCount += diffLeftCount[i - 1];
        }

        int rightCount = 1;
        if (i + 1 <= n - 2 && nums[i + 2] - nums[i + 1] == d) {
          rightCount += diffRightCount[i + 1];
        }

        int totalBridged = leftCount + 1 + rightCount;
        if (totalBridged > ans) ans = totalBridged;
      }
    }

    return ans;
  }
}