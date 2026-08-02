package controller;

import java.io.IOException;

import dao.LoginDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginDAO dao = new LoginDAO();

        int customerId = dao.checkLogin(email, password);

        System.out.println("Customer ID from Database = " + customerId);

        if (customerId > 0) {

            HttpSession session = request.getSession(true);

            session.setAttribute("customerId", customerId);
            session.setAttribute("email", email);

            System.out.println("Customer ID stored in Session = "
                    + session.getAttribute("customerId"));

            response.sendRedirect("home.jsp");

        } else {

            System.out.println("Login Failed");

            response.sendRedirect("login.jsp");
        }
    }
}