class Solution {
  List<int> arrayChange(List<int> nums, List<List<int>> operations) {
    List<int> pos = List.filled(1000001, -1);

    for (int i = 0; i < nums.length; i++) {
      pos[nums[i]] = i;
    }

    for (var op in operations) {
      int oldVal = op[0];
      int newVal = op[1];
      int idx = pos[oldVal];
      nums[idx] = newVal;
      pos[newVal] = idx;
    }

    return nums;
  }
}