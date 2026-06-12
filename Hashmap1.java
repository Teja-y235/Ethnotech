import java.util.HashMap;

public class Hashmap1 {
    public static void main(String[] args) {
        HashMap<Integer, String> livingBeing = new HashMap<>();
        livingBeing.put(1, "Human");
        livingBeing.put(2, "Dog");
        livingBeing.put(3, "Cat");
        livingBeing.put(4, "Bird");
        System.out.println("Original HashMap:");
        System.out.println(livingBeing);
        System.out.println("\nElement with key 2: " + livingBeing.get(2));
        System.out.println("\nContains key 3? " + livingBeing.containsKey(3));
        System.out.println("Contains key 5? " + livingBeing.containsKey(5));
        System.out.println("\nContains value 'Cat'? " + livingBeing.containsValue("Cat"));
        System.out.println("Contains value 'Lion'? " + livingBeing.containsValue("Lion"));
        livingBeing.remove(4);
        System.out.println("\nAfter removing key 4:");
        System.out.println(livingBeing);
    }
}