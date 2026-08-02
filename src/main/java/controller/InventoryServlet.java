package controller;

import java.io.IOException;

import dao.InventoryDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Inventory;

@WebServlet("/InventoryServlet")
public class InventoryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int productId = Integer.parseInt(request.getParameter("productId"));
            int stock = Integer.parseInt(request.getParameter("stock"));

            Inventory inventory = new Inventory();

            inventory.setProductId(productId);
            inventory.setStock(stock);

            InventoryDAO dao = new InventoryDAO();

            boolean result = dao.updateStock(inventory);

            if (result) {
                response.sendRedirect("inventorySuccess.jsp");
            } else {
                response.sendRedirect("inventoryFailed.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("inventoryFailed.jsp");
        }
    }
}