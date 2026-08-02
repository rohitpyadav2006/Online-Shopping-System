package controller;

import java.io.IOException;

import dao.TrackingDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Tracking;

@WebServlet("/TrackingServlet")
public class TrackingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int orderId = Integer.parseInt(request.getParameter("orderId"));

            Tracking tracking = new Tracking();
            tracking.setOrderId(orderId);
            tracking.setStatus("ORDER PLACED");

            TrackingDAO dao = new TrackingDAO();

            boolean result = dao.addTracking(tracking);

            if (result) {
                response.sendRedirect("trackingSuccess.jsp");
            } else {
                response.sendRedirect("trackingFailed.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("trackingFailed.jsp");
        }
    }
}