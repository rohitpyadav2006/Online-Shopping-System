package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import db.DBConnection;
import model.Payment;

public class PaymentDAO {

    public boolean makePayment(Payment payment) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO PAYMENT "
                    + "(PAYMENT_ID, ORDER_ID, PAYMENT_DATE, PAYMENT_STATUS, PAYMENT_METHOD) "
                    + "VALUES (PAYMENT_SEQ.NEXTVAL, ?, SYSDATE, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, payment.getOrderId());
            ps.setString(2, payment.getPaymentStatus());
            ps.setString(3, payment.getPaymentMethod());

            int result = ps.executeUpdate();

            if (result > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}