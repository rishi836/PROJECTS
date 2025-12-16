package com.DAO;

import com.entity.Order;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class OrderDAOImpl implements OrderDAO {

    private Connection conn;

    public OrderDAOImpl(Connection conn) {
        super();
        this.conn = conn;
    }

    public boolean saveOrder(List<Order> list) {
        boolean f = false;
        try {

            String sql = "INSERT INTO tbl_order (order_id, uname, email, phone,addr, pname,quantity, price, payment) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            conn.setAutoCommit(false);
            PreparedStatement ps = conn.prepareStatement(sql);

            for (Order o : list) {

                ps.setString(1, o.getOrder_id());
                ps.setString(2, o.getUname());
                ps.setString(3, o.getEmail());
                ps.setString(4, o.getPhone());
                ps.setString(5, o.getFulladdr());
                ps.setString(6, o.getPname());
                ps.setString(7, o.getQuantity());
                ps.setString(8, o.getPrice());
                ps.setString(9, o.getPayment());

                ps.addBatch();

            }

            int[] count = ps.executeBatch();
            conn.commit();
            f = true;
            conn.setAutoCommit(true);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;

    }

    public List<Order> getProduct(String email) {

        List<Order> list = new ArrayList<Order>();

        Order o = null;

        try {

            String sql = "select * from tbl_order where email=?";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                o = new Order();
                o.setId(rs.getInt(1));
                o.setOrder_id(rs.getString(2));
                o.setUname(rs.getString(3));
                o.setEmail(rs.getString(4));
                o.setPhone(rs.getString(5));
                o.setFulladdr(rs.getString(6));
                o.setPname(rs.getString(7));
                o.setQuantity(rs.getString(8));
                o.setPrice(rs.getString(9));
                o.setPayment(rs.getString(10));

                list.add(o);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Order> getAllOrder() {
        List<Order> list = new ArrayList<Order>();

        Order o = null;

        try {

            String sql = "select * from tbl_order";

            PreparedStatement ps = conn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                o = new Order();
                o.setId(rs.getInt(1));
                o.setOrder_id(rs.getString(2));
                o.setUname(rs.getString(3));
                o.setEmail(rs.getString(4));
                o.setPhone(rs.getString(5));
                o.setFulladdr(rs.getString(6));
                o.setPname(rs.getString(7));
                o.setQuantity(rs.getString(8));
                o.setPrice(rs.getString(9));
                o.setPayment(rs.getString(10));

                list.add(o);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean deleteOrder(int id) {
        boolean f = false;

        try {
         
            String sql = "DELETE FROM tbl_order WHERE id=? ";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    public List<Order> bill(String email) {
        List<Order> orderList = new ArrayList<>();
        try {
            String sql = "SELECT * FROM tbl_order WHERE email=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt(1));
                o.setOrder_id(rs.getString(2));
                o.setUname(rs.getString(3));
                o.setEmail(rs.getString(4));
                o.setPhone(rs.getString(5));
                o.setFulladdr(rs.getString(6));
                o.setPname(rs.getString(7));
                o.setQuantity(rs.getString(8));
                o.setPrice(rs.getString(9));
                o.setPayment(rs.getString(10));
                orderList.add(o);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return orderList;
    }

}
