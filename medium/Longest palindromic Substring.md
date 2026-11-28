What I tried first:

I first went about this problem the wrong way for the palindrome I thought what we could do is reverse the string and then try a two - pointer solution to walk back and if the letters equaled each other we would have a palindrome.

This is wrong as there are a couple of cases that the letters in the back when reversed match the letters in the front, but it's not a palindrome.

Example: "aacabdkacaa"

When you reverse this string you get: "aacakdbacaa" and as you can see with my algorithm that would make the longest palindrome "aaca" even though aaca isn't a palindrome.

What I then thought was that you could just feed the result into the function again because it seemed like there could be a recursive solution to this problem where if you ran it again it would properly find the solution. 

While this turned to be true for this case, it did not generalize to all cases. This is because the real answer could be somewhere else in the string but I am only recursively calling on an already incorrect answer.


## The correct intuition:
Palindromes are symmetrical. They grow from a center, so instead of trying to search for matches it is more optimal to pick each possible center while expanding outward on both directions and check if the characters on both sides match. There is always going to be 2n - 1 centers, since the center is either at the index or at the half step between it's index and the next and there are n-1 half steps an n steps so in total there are 2n - 1 centers

# Expansion Algo

We want to move l and r respectively to the left and right of our given center by one and check that they are still equal in the string.

if they no longer are equal what would we return? (The length of our current palindrome!)
To do this we take r and we subtract l from it to get our length. So if R went 4 to the right and is at index 10 and l is at index 0 we can return 10 - 0 = 10 which is the length of our palindrome. However since in the while loop we subtract/add 1 each time then on the last pass through we have overshot by 1 

That makes the return statement: return r - l -1; // since the loop overshoots by one on each side.


# Main For Loop

We need to now iterate through the loop and check each i as if it is a center. Since there are centers and half-centers depending on if you are an even or odd length palindrome we need to check both:
- final odd = expand(i, i);
- final even = expand(i, i + 1);
- final eln = max(odd, even);

from there we do a simple max algorithm so that we always have the highest current palindrome and make sure we set the start to the correct index.


Then once we finished the loop we just need to return the substring that starts at the start variable and goes from start to maxLen.



## Time Complexity

Turns out the recursive idea I had wasn't all wasted. This approach is O(N^2) time with O(1) space, but there is a dynamic programming solution that is going to be O(N^2) time and space.

# Manacher's algorithm: O(N)

It turns out it's actually possible to solve this in  O(N) time complexity. We can take the symmetry idea even further. Currently every call start from radius 0 for a given i and compares characters from scratch. A important observation is when we move to a new center, there are some characters that have **already been compared**. Since we have our list of the longest palindrome we have seen that means for any given i we can make a claim wether or not it's inside the palindrome, and if it is that means we **know** it's lower bound on i's radius for free because it's just 2 * center - i. 

Now there is a problem here which is the even case. You see previously we discussed that a center can be either odd or even; "abba" has an even center and "tacocat" has an odd center. This causes a problem because we want to store p[i]: the radius of the longest palindrome centered at i.We also want to store Center and right: the palindrome we've found that reaches furthest right, and its right edge. We can't store center if it's even because it's center is a decimal which can't be an index. 

To solve this you can insert a character into the string alternating "#" and it will always make the string odd. For a string of length n, you would be inserting a character in front for every character which would be n characters, and then one more at the end. This means you will be inserting n + 1 characters always. There are n characters + n + 1 that we insert gives us 2n + 1, which by definition has to be odd. 

# The Algo

For each i < right, i is inside the covering palindrome so it's mirror is m = 2 * center - i. Start with p[i] = min(p[m], right -i)

If p[m] fits inside the covering palindrome, the mirror's palindrome is copied exactly, so i gets the same radius. If p[m] is bigger than right - i, we only know the part up to right. Beyond right we haven't seen yet so we cap at right -i and try expanding.
Then expand from that radius using the same loop as before
Update center and right if this palindrome reaches further right.



