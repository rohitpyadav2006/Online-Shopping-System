package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import db.DBConnection;
import model.Inventory;

public class InventoryDAO {

    public boolean updateStock(Inventory inventory) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "UPDATE INVENTORY SET STOCK = ? WHERE PRODUCT_ID = ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, inventory.getStock());
            ps.setInt(2, inventory.getProductId());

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