package LinkedList;

public class Busstop {
    String stopName;
    Busstop next;

    Busstop(String stopName) {
        this.stopName = stopName;
        this.next = null;
    }
}

class BusRoute {

    Busstop stop;

    public void addStop(String stopName) {

        Busstop newStop = new Busstop(stopName);

        if (stop == null) {
            stop = newStop;
            return;
        }

        Busstop temp = stop;

        while (temp.next != null) {
            temp = temp.next;
        }

        temp.next = newStop;
    }

    public void displayRoute() {
        Busstop temp = stop;

        while (temp != null) {
            System.out.print(temp.stopName);

            if (temp.next != null) {
                System.out.print(" -> ");
            }

            temp = temp.next;
        }

        System.out.println();
    }

    public static void main(String[] args) {

        BusRoute route = new BusRoute();

        route.addStop("Railway Station");
        route.addStop("V College");
        route.addStop("Bus Stand");
        route.addStop("Market");

        System.out.println("Bus Route:");
        route.displayRoute();
    }
}