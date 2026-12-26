class Solution {
  List<int> toggleLightBulbs(List<int> bulbs) {
    final List<bool> isOn = List<bool>.filled(101, false);

    for (final int b in bulbs) {
      isOn[b] = !isOn[b];
    }

    final List<int> result = <int>[];
    for (int b = 1; b <= 100; b++) {
      if (isOn[b]) {
        result.add(b);
      }
    }

    return result;
  }
}