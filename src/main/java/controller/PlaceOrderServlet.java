package controller;

import java.io.IOException;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.OrderModel;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        HttpSession session = request.getSession(false);


        if (session == null || session.getAttribute("customerId") == null) {

            response.sendRedirect("login.jsp");
            return;

        }


        try {


            int customerId = (Integer) session.getAttribute("customerId");

            double totalAmount = Double.parseDouble(
                    request.getParameter("totalAmount")
            );


            OrderModel order = new OrderModel();

            order.setCustomerId(customerId);

            order.setTotalAmount(totalAmount);



            OrderDAO dao = new OrderDAO();


            // Order ID receive hoga
            int orderId = dao.placeOrder(order);



            if (orderId > 0) {


                // Order ID save for payment and tracking
                session.setAttribute("orderId", orderId);


                // Amount save for payment
                session.setAttribute("totalAmount", totalAmount);



                response.sendRedirect("orderSuccess.jsp");


            } else {


                response.sendRedirect("orderFailed.jsp");


            }



        } catch (Exception e) {


            e.printStackTrace();

            response.sendRedirect("orderFailed.jsp");


        }

    }
}