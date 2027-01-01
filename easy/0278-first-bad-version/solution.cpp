// The API isBadVersion is defined for you.
// bool isBadVersion(int version);

class Solution {
public:
    int firstBadVersion(int n) {
        long long left = 1;
        long long right = n;

        while (left < right) {
            long long mid = left + (right - left) / 2;
            if (isBadVersion(static_cast<int>(mid))) {
                right = mid;
            } else {
                left = mid + 1;
            }
        }

        return static_cast<int>(left);
    }
};