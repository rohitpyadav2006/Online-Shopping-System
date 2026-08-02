package controller;

import java.io.IOException;

import dao.PaymentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Payment;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        try {


            HttpSession session = request.getSession(false);


            if(session == null || session.getAttribute("orderId") == null){

                response.sendRedirect("login.jsp");
                return;

            }


            // Order ID session se milegi
            int orderId = (Integer) session.getAttribute("orderId");



            String paymentMethod = request.getParameter("paymentMethod");



            Payment payment = new Payment();


            payment.setOrderId(orderId);

            payment.setPaymentStatus("SUCCESS");

            payment.setPaymentMethod(paymentMethod);



            PaymentDAO dao = new PaymentDAO();


            boolean result = dao.makePayment(payment);



            if(result){


                response.sendRedirect("paymentSuccess.jsp");


            }
            else{


                response.sendRedirect("paymentFailed.jsp");


            }



        } catch(Exception e){


            e.printStackTrace();

            response.sendRedirect("paymentFailed.jsp");


        }

    }
}