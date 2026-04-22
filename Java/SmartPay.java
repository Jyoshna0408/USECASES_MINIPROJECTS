import java.util.Scanner;

// 1. Creating Interface
interface Billable {
    double calculateBill();
}

// 2. Bill Class
class Bill implements Billable {

    String name, type;
    int prev, cur, unit;
    double amt, tax, total;

    Bill(String name, String type, int prev, int cur) {
        this.name = name;
        this.type = type;
        this.prev = prev;
        this.cur = cur;
        this.unit = cur - prev;
    }

    public double calculateBill() {

        if (type.equalsIgnoreCase("EB")) {

            if (unit <= 100)
                amt = unit * 1;

            else if (unit <= 300)
                amt = (100 * 1) + ((unit - 100) * 2);

            else
                amt = (100 * 1) + (200 * 2) + ((unit - 300) * 5);
        }

        else if (type.equalsIgnoreCase("WB")) {

            if (unit <= 100)
                amt = unit * 0.5;

            else if (unit <= 300)
                amt = (100 * 0.5) + ((unit - 100) * 1.5);

            else
                amt = (100 * 0.5) + (200 * 1.5) + ((unit - 300) * 3);
        }

        tax = amt * 0.10;
        total = amt + tax;

        return total;
    }

    void show() {

        if (type.equalsIgnoreCase("EB"))
            System.out.println("         *** ELECTRICITY BILL ***");
        else
            System.out.println("           *** WATER BILL ***");

        System.out.println("-------------------------------------------");
        System.out.printf("%-22s : %d\n", "Previous Reading", prev);
        System.out.printf("%-22s : %d\n", "Current Reading", cur);
        System.out.printf("%-22s : %d\n", "Units Consumed", unit);
        System.out.printf("%-22s : $%.2f\n", "Amount", amt);
        System.out.printf("%-22s : $%.2f\n", "Tax (10%)", tax);
        System.out.printf("%-22s : $%.2f\n", "Bill Total", total);
        //System.out.println("-------------------------------------------");
        System.out.println();

    }
}

// 3. Main Class
public class SmartPay {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        while (true) {

            System.out.println("\n=================================================");
            System.out.println("         SMART CITY UTILITY BILL SYSTEM");
            System.out.println("=================================================");

            System.out.print("Enter Customer Name (or type 'q' to exit): ");
            String nm = sc.nextLine();

            if (nm.equalsIgnoreCase("q")) {
                System.out.println("\nTHANK YOU FOR USING SMART CITY UTILITY BILL SYSTEM. HAVE A GREAT DAY!");
                break;
            }

            // Electricity Input
            System.out.println("\n--- Electricity Details ---");
            System.out.print("Previous Reading: ");
            int ep = sc.nextInt();

            System.out.print("Current Reading : ");
            int ec = sc.nextInt();

            // Water Input
            System.out.println("\n--- Water Details ---");
            System.out.print("Previous Reading: ");
            int wp = sc.nextInt();

            System.out.print("Current Reading : ");
            int wc = sc.nextInt();

            sc.nextLine();

            if (ep > ec || wp > wc) {
                System.out.println("\n Invalid meter readings!");
                continue;
            }

            Bill eb = new Bill(nm, "EB", ep, ec);
            Bill wb = new Bill(nm, "WB", wp, wc);

            eb.calculateBill();
            wb.calculateBill();

            double grandTotal = eb.total + wb.total;

            // Final Receipt
            System.out.println("\n=================================================");
            System.out.println("          HYDERABAD SMART GOVERNANCE PORTAL");
            System.out.println("            DIGITAL UTILITY BILL RECEIPT");
            System.out.println("=================================================");

            System.out.printf("%-20s : %s\n", "Customer Name", nm);
            
            System.out.println();

            eb.show();
            wb.show();

            System.out.println("=================================================");
            System.out.printf("%-25s $%.2f\n", "GRAND TOTAL :", grandTotal);
            System.out.println("=================================================");
            System.out.println("     Thank you for supporting Smart City");
            System.out.println("=================================================\n");
            //System.out.println();
        }

        sc.close();
    }
}