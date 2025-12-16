package com.entity;

public class ProductDtls {

    private int pid;
    private String pname;
    private String category;
    private String quan;
    private String price;
    private String status;
    private String photo;

    public ProductDtls() {
        super();
    }

    public ProductDtls(String pname, String category, String quan, String price, String status, String photo) {
        this.pname = pname;
        this.category = category;
        this.quan = quan;
        this.price = price;
        this.status = status;
        this.photo = photo;
    }

    public int getPid() {
        return pid;
    }

    public void setPid(int pid) {
        this.pid = pid;
    }

    public String getPname() {
        return pname;
    }

    public void setPname(String pname) {
        this.pname = pname;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getQuan() {
        return quan;
    }

    public void setQuan(String quan) {
        this.quan = quan;
    }
    
       
    public String getPrice() {
        return price;
    }

    public void setPrice(String price) {
        this.price = price;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getPhoto() {
        return photo;
    }

    public void setPhoto(String photo) {
        this.photo = photo;
    }

    @Override
    public String toString() {
        return "ProductDtls{" + "pid=" + pid + ", pname=" + pname + ", category=" + category + ", quan=" + quan + ", price=" + price + ", status=" + status + ", photo=" + photo + '}';
    }


   

}
