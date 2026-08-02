package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import db.DBConnection;

public class LoginDAO {

    public int checkLogin(String email, String password) {

        int customerId = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT CUSTOMER_ID FROM CUSTOMER WHERE EMAIL=? AND PASSWORD=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                customerId = rs.getInt("CUSTOMER_ID");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customerId;
    }
}