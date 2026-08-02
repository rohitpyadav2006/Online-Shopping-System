package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import db.DBConnection;
import model.Tracking;

public class TrackingDAO {

    public boolean addTracking(Tracking tracking) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO TRACKING (TRACKING_ID, ORDER_ID, STATUS) "
                       + "VALUES (TRACKING_SEQ.NEXTVAL, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, tracking.getOrderId());
            ps.setString(2, tracking.getStatus());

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