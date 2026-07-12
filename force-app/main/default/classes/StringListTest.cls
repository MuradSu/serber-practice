public class StringListTest {

     // Public method
    public static List<String> generateStringList(Integer n) {
       
        List<String> ls = new List<String>();
          for(Integer i=0;i<n;i++)

        {

            ls.add('Test '+i);

            System.debug(ls[i]);

        }

        return ls;
    }
}