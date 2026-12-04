package murach.data;

import java.io.*;
import java.util.*;
import murach.business.Product;

public class ProductIO {

    public static Product getProduct(String code, String filepath) {
        if (code == null || filepath == null) {
            return null;
        }
        try {
            File file = new File(filepath);
            if (!file.exists()) {
                return null;
            }
            BufferedReader in = new BufferedReader(new FileReader(file));
            String line = in.readLine();
            while (line != null) {
                StringTokenizer t = new StringTokenizer(line, "|");
                if (t.countTokens() >= 3) {
                    String productCode = t.nextToken().trim();
                    if (code.equalsIgnoreCase(productCode)) {
                        String description = t.nextToken().trim();
                        double price = Double.parseDouble(t.nextToken().trim());
                        Product p = new Product();
                        p.setCode(productCode);
                        p.setDescription(description);
                        p.setPrice(price);
                        in.close();
                        return p;
                    }
                }
                line = in.readLine();
            }
            in.close();
            return null;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static ArrayList<Product> getProducts(String filepath) {
        ArrayList<Product> products = new ArrayList<>();
        if (filepath == null) {
            return products;
        }
        File file = new File(filepath);
        if (!file.exists()) {
            return products;
        }
        try (BufferedReader in = new BufferedReader(new FileReader(file))) {
            String line = in.readLine();
            while (line != null) {
                StringTokenizer t = new StringTokenizer(line, "|");
                if (t.countTokens() >= 3) {
                    String code = t.nextToken().trim();
                    String description = t.nextToken().trim();
                    String priceAsString = t.nextToken().trim();
                    double price = Double.parseDouble(priceAsString);
                    Product p = new Product();
                    p.setCode(code);
                    p.setDescription(description);
                    p.setPrice(price);
                    products.add(p);
                }
                line = in.readLine();
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return products;
    }
}
