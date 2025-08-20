package beans;

public class CartItem {
    private int id;
    private String bookTitle;
    private double price;
    private int quantity;
    private String status;

    public CartItem() {

    }

    public double getSubTotal() {
        return subTotal;
    }

    public void setSubTotal(double subTotal) {
        this.subTotal = subTotal;
    }

    private double subTotal;

    public CartItem(int id, String bookTitle, double price, int quantity, String status, double subTotal) {
        this.id = id;
        this.bookTitle = bookTitle;
        this.price = price;
        this.quantity = quantity;
        this.status = status;
        this.subTotal = subTotal;
    }

    // Getters
    public int getId() { return id; }

    public String getBookTitle() { return bookTitle; }
    public double getPrice() { return price; }
    public int getQuantity() { return quantity; }
    public String getStatus() { return status; }

    // Setters
    public void setId(int id) { this.id = id; }
    public void setBookTitle(String bookTitle) { this.bookTitle = bookTitle; }
    public void setPrice(double price) { this.price = price; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public void setStatus(String status) { this.status = status; }

}
