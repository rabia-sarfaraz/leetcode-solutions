class Solution {
  int minimumBuckets(String hamsters) {
    int n = hamsters.length;
    int buckets = 0;

    for (int i = 0; i < n; i++) {
      if (hamsters[i] == 'H') {
        if (i + 1 < n && hamsters[i + 1] == '.') {
          buckets++;
          i += 2; // i + 1 par bucket rakha; i + 2 par 'H' ho toh woh bhi cover ho sakta hai
        } else if (i - 1 >= 0 && hamsters[i - 1] == '.') {
          buckets++;
        } else {
          return -1;
        }
      }
    }

    return buckets;
  }
}