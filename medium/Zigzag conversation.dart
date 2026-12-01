class Solution {
  
  String convert(String s, int numRows)
  {
    if(numRows == 1 || s.length <= numRows){
        return s;
    }
    List<List<String>> rows = [];
    for(int i = 0; i < numRows; i++) {
        rows.add([]);
    }

    var currentRow = 0;
    var i = 0;

    while(i < s.length)
    {
        while(i < s.length && currentRow < numRows)
        {
            if (i > 0 && currentRow == 0){
                currentRow++;
            }
            rows[currentRow].add(s[i]);
            currentRow++;
            i++;
        }
        while(i < s.length && currentRow != 0)
         {
            if(currentRow == numRows){
                --currentRow;
            }
            rows[--currentRow].add(s[i]);
            i++;
        }


    }
    String x = "";
    for(int i = 0; i < rows.length; i++){
        String part = rows[i].join("");
        x = x + part;
    }

    return x;
  }
}