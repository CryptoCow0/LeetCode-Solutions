**Solved**
For this one the way I went about it was since the input size was bounded from 1 <= s.length <=1000 I thought it would have an atrocious time complexity.
My solution was to split up the zig zag in two while loops with one being responsible for marching downwards in the same column while a tracking variable checked that you weren't out of bounds. After you had gone down all the rows, another while loop would then go that would just march you backwards.

I created a List of lists of ints that had numRows of lists inside it. (List<int> x = [ [], []] if numRows was 2). Then I could in the while loop add into this list each string in the right row. At the end of the logic I could just do one for loop and join each row because it would then be in order and add it to the previous string.


Optimization: You are given String s and numRows and since it is zig zag where you start walking down you can return early in certain cases. The first is if numRows is equal to 1. The second is the length of s is less than or equal to numRows, because you would just fill each list with the values and then read them and join them to get the same s.



Optimal Solution: Time complexity of my Algorithm is O(N) because you only ever half to walk through the string once. This is the optimal time complexity for the solution.