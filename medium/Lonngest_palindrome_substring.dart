import 'dart:math';

class Solution {
  String longestPalindrome(String s) {
    if (s.length < 2) return s;

    int start = 0;
    int maxLen = 1;

    // Expands outward from (l, r) and returns the palindrome's length.
    int expand(int l, int r) {
      while (l >= 0 && r < s.length && s[l] == s[r]) {
        l--;
        r++;
      }
      return r - l - 1; // loop overshoots by one on each side
    }

    for (int i = 0; i < s.length; i++) {
      final odd = expand(i, i);       // center on a character
      final even = expand(i, i + 1);  // center between characters
      final len = max(odd, even);

      if (len > maxLen) {
        maxLen = len;
        start = i - (len - 1) ~/ 2;
      }
    }

    return s.substring(start, start + maxLen);
  }
}