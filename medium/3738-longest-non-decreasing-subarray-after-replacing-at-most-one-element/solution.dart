class Solution {
  int longestSubarray(List<int> nums) {
    int n = nums.length;
    if (n <= 2) return n;

    List<int> endLen = List.filled(n, 1);
    int ans = 1;
    for (int i = 1; i < n; i++) {
      if (nums[i - 1] <= nums[i]) {
        endLen[i] = endLen[i - 1] + 1;
      }
      if (endLen[i] > ans) ans = endLen[i];
    }

    List<int> startLen = List.filled(n, 1);
    for (int i = n - 2; i >= 0; i--) {
      if (nums[i] <= nums[i + 1]) {
        startLen[i] = startLen[i + 1] + 1;
      }
      if (startLen[i] > ans) ans = startLen[i];
    }

    for (int i = 0; i < n; i++) {
      int left = i > 0 ? endLen[i - 1] : 0;
      int right = i + 1 < n ? startLen[i + 1] : 0;

      // Replace nums[i] to extend left or right segment by 1
      if (left + 1 > ans) ans = left + 1;
      if (right + 1 > ans) ans = right + 1;

      // Bridge left and right if nums[i - 1] <= nums[i + 1]
      if (i > 0 && i + 1 < n && nums[i - 1] <= nums[i + 1]) {
        int bridged = left + 1 + right;
        if (bridged > ans) ans = bridged;
      }
    }

    return ans;
  }
}