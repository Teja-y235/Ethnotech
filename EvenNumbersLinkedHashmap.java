import java.util.LinkedHashMap;
import java.util.Map;

public class EvenNumbersLinkedHashmap {
    public static void main(String[] args) {
        LinkedHashMap<String, Integer> numbers = new LinkedHashMap<>();
        
        numbers.put("One", 1);
        numbers.put("Two", 2);
        numbers.put("Three", 3);
        numbers.put("Four", 4);
        numbers.put("Five", 5);
        numbers.put("Six", 6);

        System.out.println("Even Numbers:");

        for (Map.Entry<String, Integer> entry : numbers.entrySet()) {
            if (entry.getValue() % 2 == 0) {
                System.out.println(entry.getKey() + " = " + entry.getValue());
            }
        }
    }
}