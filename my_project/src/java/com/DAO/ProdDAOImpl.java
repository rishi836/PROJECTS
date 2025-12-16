/**
 *
 * @author Mahi
 */
package com.DAO;

import com.entity.ProductDtls;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ProdDAOImpl implements ProdDAO {

    private Connection conn;

    public ProdDAOImpl(Connection conn) {
        super();
        this.conn = conn;
    }

public boolean addProds(ProductDtls pd) {
    boolean f = false;

    try {


        String sql = "INSERT INTO product_dtls(pname, category, quan, price, status, photo) VALUES (?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);

        ps.setString(1, pd.getPname());
        ps.setString(2, pd.getCategory());
        ps.setString(3, pd.getQuan());
        ps.setString(4, pd.getPrice());
        ps.setString(5, pd.getStatus());
        ps.setString(6, pd.getPhoto());

        int i = ps.executeUpdate();
        if (i == 1) {
            f = true;
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
    return f;
}


    public List<ProductDtls> getAllProds() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {

            String sql = "select * from product_dtls";
            PreparedStatement ps = conn.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                pd = new ProductDtls();
                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public ProductDtls getProdById(int id) {
        ProductDtls pd = null;
        try {
            String sql = "SELECT * FROM product_dtls WHERE pid = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                pd = new ProductDtls();
                pd.setPid(rs.getInt("pid"));
                pd.setPname(rs.getString("pname"));
                pd.setCategory(rs.getString("category"));
                pd.setQuan(rs.getString("quan"));
                pd.setPrice(rs.getString("price"));
                pd.setStatus(rs.getString("status"));
                pd.setPhoto(rs.getString("photo"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return pd;
    }

    public boolean updateEditProd(ProductDtls pd) {
        boolean f = false;
        try {

            String sql = "UPDATE product_dtls SET pname=?, category=?, quan=?,price=?, status=? WHERE pid=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, pd.getPname());
            ps.setString(2, pd.getCategory());
            ps.setString(3, pd.getQuan());
            ps.setString(4, pd.getPrice());
            ps.setString(5, pd.getStatus());

            ps.setInt(6, pd.getPid());

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return f;
    }

    public boolean deleteProd(int id) {

        boolean f = false;
        try {
            String sql = "delete from product_dtls where pid=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            int i = ps.executeUpdate();

            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
        }

        return f;
    }

   
    
    public List<ProductDtls> getRecentProduct() {
        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where status=? order by pid DESC";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Active");

            ResultSet rs = ps.executeQuery();
            int i = 1;
            while (rs.next() && i <= 4) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
                i++;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

    public List<ProductDtls> getAllRecentProduct() {
        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where  status=? order by pid DESC";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Active");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;

    }

    public List<ProductDtls> getLeafyGreens() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=? order by pid DESC";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Leafy Greens");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();
            int i = 1;
            while (rs.next() && i <= 4) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
                i++;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

    public List<ProductDtls> getRootVegetables() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Root Vegetables");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();
            int i = 1;
            while (rs.next() && i <= 4) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
                i++;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

    public List<ProductDtls> getFruitingVegetables() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Fruiting Vegetables");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();
            int i = 1;
            while (rs.next() && i <= 4) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
                i++;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;

    }

    public List<ProductDtls> getFruits() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Fruits");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();
            int i = 1;
            while (rs.next() && i <= 4) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
                i++;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

    public List<ProductDtls> getAllLeafyGreens() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=? order by pid DESC";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Leafy Greens");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;

    }

    public List<ProductDtls> getAllRootVegetables() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Root Vegetables");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;

    }

    public List<ProductDtls> getAllFruitingVegetables() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Fruiting Vegetables");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);

            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;

    }

    public List<ProductDtls> getAllFruits() {

        List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category=? and status=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "Fruits");
            ps.setString(2, "Active");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

    public List<ProductDtls> getProdBySearch(String ch) {
    List<ProductDtls> list = new ArrayList<ProductDtls>();
        ProductDtls pd = null;

        try {
            String sql = "select * from  product_dtls where category like ? and status like ? or pname like ?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, "%"+ch+"%");
            ps.setString(2, "Active");
            ps.setString(3, "%"+ch+"%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                pd = new ProductDtls();

                pd.setPid(rs.getInt(1));
                pd.setPname(rs.getString(2));
                pd.setCategory(rs.getString(3));
                pd.setQuan(rs.getString(4));
                pd.setPrice(rs.getString(5));
                pd.setStatus(rs.getString(6));
                pd.setPhoto(rs.getString(7));

                list.add(pd);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return list;
    }

}
