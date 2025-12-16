package com.DAO;

import com.entity.Cart;
import com.entity.ProductDtls;
import java.util.List;

public interface CartDAO {

    public boolean addCart(Cart c);

    public List<Cart> getProductByUser(int uid);

    public boolean deleteProduct(int pid, int uid, int cid);

    public boolean updateCartQuantity(int cid, int quantity);

}
