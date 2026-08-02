package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import db.DBConnection;
import model.Cart;

public class CartDAO {

    // Add Product to Cart
    public boolean addToCart(Cart cart) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO CART (CART_ID, CUSTOMER_ID, PRODUCT_ID, QUANTITY) VALUES (CART_SEQ.NEXTVAL, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, cart.getCustomerId());
            ps.setInt(2, cart.getProductId());
            ps.setInt(3, cart.getQuantity());

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // View Cart
    public List<Cart> getAllCartItems(int customerId) {

        List<Cart> list = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            String sql = "SELECT c.CART_ID, c.CUSTOMER_ID, c.PRODUCT_ID, c.QUANTITY, p.PRODUCT_NAME, p.PRICE FROM CART c JOIN PRODUCT p ON c.PRODUCT_ID = p.PRODUCT_ID WHERE c.CUSTOMER_ID=? ORDER BY c.CART_ID";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, customerId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Cart cart = new Cart();

                cart.setCartId(rs.getInt("CART_ID"));
                cart.setCustomerId(rs.getInt("CUSTOMER_ID"));
                cart.setProductId(rs.getInt("PRODUCT_ID"));
                cart.setQuantity(rs.getInt("QUANTITY"));
                cart.setProductName(rs.getString("PRODUCT_NAME"));
                cart.setPrice(rs.getDouble("PRICE"));

                list.add(cart);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
 // Remove Item From Cart
    public boolean deleteCart(int cartId) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM CART WHERE CART_ID=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, cartId);

            int i = ps.executeUpdate();

            if (i > 0) {
                status = true;
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}