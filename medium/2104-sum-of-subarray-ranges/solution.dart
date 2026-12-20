class Solution {
  int subArrayRanges(List<int> nums) {
    int n = nums.length;
    if (n <= 1) return 0;

    int sumMax = _sumExtremes(nums, isMax: true);
    int sumMin = _sumExtremes(nums, isMax: false);

    return sumMax - sumMin;
  }

  int _sumExtremes(List<int> nums, {required bool isMax}) {
    int n = nums.length;
    List<int> prev = List.filled(n, -1);
    List<int> next = List.filled(n, n);
    List<int> stack = [];

    // Previous strict extreme (PGE for max, PLE for min)
    for (int i = 0; i < n; i++) {
      while (stack.isNotEmpty) {
        int top = stack.last;
        bool shouldPop = isMax ? nums[top] <= nums[i] : nums[top] >= nums[i];
        if (shouldPop) {
          stack.removeLast();
        } else {
          break;
        }
      }
      prev[i] = stack.isEmpty ? -1 : stack.last;
      stack.add(i);
    }

    stack.clear();

    // Next non-strict extreme (NGE for max, NLE for min) to avoid duplicate counting
    for (int i = n - 1; i >= 0; i--) {
      while (stack.isNotEmpty) {
        int top = stack.last;
        bool shouldPop = isMax ? nums[top] < nums[i] : nums[top] > nums[i];
        if (shouldPop) {
          stack.removeLast();
        } else {
          break;
        }
      }
      next[i] = stack.isEmpty ? n : stack.last;
      stack.add(i);
    }

    int total = 0;
    for (int i = 0; i < n; i++) {
      int leftCount = i - prev[i];
      int rightCount = next[i] - i;
      total += nums[i] * leftCount * rightCount;
    }

    return total;
  }
}