/**
 *
 * @author Mahi
 */
package com.DAO;

import com.entity.Cart;
import com.entity.ProductDtls;
import com.mysql.cj.xdevapi.PreparableStatement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CartDAOImpl implements CartDAO {

    private Connection conn;

    public CartDAOImpl(Connection conn) {
        this.conn = conn;
    }

    public boolean addCart(Cart c) {
        boolean f = false;
        try {


            String sql = "INSERT INTO cart(pid, uid, pname, category,quantity, price, total_price,photo) VALUES (?, ?, ?,?, ?, ?,?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, c.getPid());
            ps.setInt(2, c.getUid());
            ps.setString(3, c.getPname());
            ps.setString(4, c.getCategory());
            ps.setString(5, c.getQuantity());
            ps.setDouble(6, c.getPrice());
            ps.setDouble(7, c.getTotalPrice());
            ps.setString(8, c.getPhoto());

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;  // Successfully added to the cart
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    public List<Cart> getProductByUser(int uid) {

        List<Cart> list = new ArrayList<Cart>();
        Cart c = null;

        double totalPrice = 0;

        try {

            String sql = "select * from cart where uid=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, uid);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                c = new Cart();
                c.setCid(rs.getInt(1));
                c.setPid(rs.getInt(2));
                c.setUid(rs.getInt(3));
                c.setPname(rs.getString(4));
                c.setCategory(rs.getString(5));
                c.setQuantity(rs.getString(6));
                c.setPrice(rs.getDouble(7));

                totalPrice = totalPrice + rs.getDouble(8);
                c.setTotalPrice(totalPrice);
                c.setPhoto(rs.getString(9));
                list.add(c);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean deleteProduct(int pid, int uid, int cid) {

        boolean f = false;

        try {

            String sql = "DELETE FROM cart WHERE pid = ? AND uid = ? AND cid = ?";

            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, pid);
            ps.setInt(2, uid);
            ps.setInt(3, cid);

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    public boolean updateCartQuantity(int cid, int quantity) {
        boolean success = false;
        try {
            String sql = "UPDATE cart SET quantity = ?, total_price = price * ? WHERE cid = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, quantity);
            ps.setInt(2, quantity); // Multiplying by the quantity to update total_price
            ps.setInt(3, cid);

            int i = ps.executeUpdate();
            if (i > 0) {
                success = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return success;
    }



}
