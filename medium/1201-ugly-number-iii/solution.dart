class Solution {
  int nthUglyNumber(int n, int a, int b, int c) {
    int gcd(int x, int y) {
      while (y != 0) {
        int t = x % y;
        x = y;
        y = t;
      }
      return x;
    }

    int lcm(int x, int y) {
      return (x ~/ gcd(x, y)) * y;
    }

    int ab = lcm(a, b);
    int bc = lcm(b, c);
    int ac = lcm(a, c);
    int abc = lcm(ab, c);

    int countUgly(int x) {
      return (x ~/ a) +
          (x ~/ b) +
          (x ~/ c) -
          (x ~/ ab) -
          (x ~/ bc) -
          (x ~/ ac) +
          (x ~/ abc);
    }

    int left = 1;
    int right = 2000000000;

    while (left < right) {
      int mid = left + ((right - left) >> 1);
      if (countUgly(mid) >= n) {
        right = mid;
      } else {
        left = mid + 1;
      }
    }

    return left;
  }
}