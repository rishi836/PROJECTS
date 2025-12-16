package com.entity;

public class Order {

    private int id;
    private String order_id;
    private String uname;
    private String email;
    private String phone;
    private String fulladdr;
    private String pname;
    private String Quantity;
    private String price;
    private String payment;

    public Order() {
        super();
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getOrder_id() {
        return order_id;
    }

    public void setOrder_id(String order_id) {
        this.order_id = order_id;
    }

    public String getUname() {
        return uname;
    }

    public void setUname(String uname) {
        this.uname = uname;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getFulladdr() {
        return fulladdr;
    }

    public void setFulladdr(String fulladdr) {
        this.fulladdr = fulladdr;
    }

    public String getPname() {
        return pname;
    }

    public void setPname(String pname) {
        this.pname = pname;
    }

    public String getQuantity() {
        return Quantity;
    }

    public void setQuantity(String Quantity) {
        this.Quantity = Quantity;
    }

    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getPayment() {
        return payment;
    }

    public void setPayment(String payment) {
        this.payment = payment;
    }

    @Override
    public String toString() {
        return "Order{" + "id=" + id + ", order_id=" + order_id + ", uname=" + uname + ", email=" + email + ", phone=" + phone + ", fulladdr=" + fulladdr + ", pname=" + pname + ", Quantity=" + Quantity + ", price=" + price + ", payment=" + payment + '}';
    }

}
