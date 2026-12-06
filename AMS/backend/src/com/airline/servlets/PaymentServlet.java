package com.airline.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * PaymentServlet handles simulated payment processing
 */
@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("bookingReference") == null) {
            response.sendRedirect("frontend/login.html");
            return;
        }
        
        String bookingRef = (String) session.getAttribute("bookingReference");
        String cardNumber = request.getParameter("card_number");
        String cvv = request.getParameter("cvv");
        double amount = Double.parseDouble(request.getParameter("amount"));
        
        // Simulate payment processing (validation only)
        if (cardNumber != null && cardNumber.length() == 16 && cvv != null && cvv.length() == 3) {
            session.setAttribute("paymentStatus", "success");
            response.sendRedirect(request.getContextPath() + "/payment_success.jsp?ref=" + bookingRef);
        } else {
            session.setAttribute("paymentStatus", "failed");
            response.sendRedirect(request.getContextPath() + "/payment_failure.jsp");
        }
    }
}
