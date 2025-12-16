/**
 *
 * @author Mahi
 */
package com.DAO;

import com.entity.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAOImpl implements UserDAO {

    private Connection conn;

    public UserDAOImpl(Connection conn) {
        super();
        this.conn = conn;
    }

    public boolean userRegister(User us) {
        boolean f = false;

        try {
            String checkSql = "SELECT COUNT(*) FROM reg WHERE email = ?";
            PreparedStatement checkPs = conn.prepareStatement(checkSql);
            checkPs.setString(1, us.getEmail());
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                int count = rs.getInt(1);
                if (count > 0) {
                    return f;
                }
            }

            String sql = "INSERT INTO reg (uname, email, phone, pass) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, us.getUname());
            ps.setString(2, us.getEmail());
            ps.setString(3, us.getPhone());
            ps.setString(4, us.getPass());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }

    public User login(String email, String pass) {
        User us = null;

        try {
            String sql = "select * from reg where email=? and pass=?";
            PreparedStatement ps = this.conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                us = new User();
                us.setUid(rs.getInt(1));
                us.setUname(rs.getString(2));
                us.setEmail(rs.getString(3));
                us.setPhone(rs.getString(4));
                us.setPass(rs.getString(5));
                us.setAddr(rs.getString(6));
                us.setLandmark(rs.getString(7));
                us.setCity(rs.getString(8));
                us.setState(rs.getString(9));
                us.setPincode(rs.getString(10));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return us;
    }

    public boolean checkPassword(int uid, String pass) {
        boolean f = false;

        try {

            String sql = "select * from reg where uid=? and pass=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, uid);
            ps.setString(2, pass);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;

    }

    public boolean updateProfile(User us) {
        boolean f = false;

        try {

            String sql = "update reg set uname=?, email=?, phone=? where uid=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, us.getUname());
            ps.setString(2, us.getEmail());
            ps.setString(3, us.getPhone());
            ps.setInt(4, us.getUid());

            int i = ps.executeUpdate();
            if (i == 1) {
                f = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
}
