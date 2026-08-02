package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import db.DBConnection;
import model.OrderModel;

public class OrderDAO {

    public int placeOrder(OrderModel order) {

        int orderId = 0;

        try {

            Connection con = DBConnection.getConnection();

            String sql = 
            "INSERT INTO ORDERS (ORDER_ID, CUSTOMER_ID, ORDER_DATE, TOTAL_AMOUNT) "
            + "VALUES (ORDER_SEQ.NEXTVAL, ?, SYSDATE, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, order.getCustomerId());
            ps.setDouble(2, order.getTotalAmount());

            int result = ps.executeUpdate();

            if (result > 0) {

                String getId = "SELECT ORDER_SEQ.CURRVAL FROM DUAL";

                PreparedStatement ps2 = con.prepareStatement(getId);

                ResultSet rs = ps2.executeQuery();

                if (rs.next()) {

                    orderId = rs.getInt(1);

                }

            }

            con.close();

        } catch (Exception e) {

            e.printStackTrace();

        }

        return orderId;
    }
}