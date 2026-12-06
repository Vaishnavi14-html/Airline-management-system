package com.airline.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.airline.dao.PassengerDAO;

/**
 * ProfileServlet handles passenger profile updates.
 */
@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("passengerId") == null) {
            response.sendRedirect(request.getContextPath() + "/frontend/login.html");
            return;
        }

        int passengerId = (int) session.getAttribute("passengerId");
        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        PassengerDAO passengerDAO = new PassengerDAO();
        boolean updated = passengerDAO.updatePassenger(passengerId, fullName, email, phone);
        if (updated) {
            session.setAttribute("userName", fullName);
            session.setAttribute("userEmail", email);
            session.setAttribute("profileMessage", "Profile updated successfully.");
        } else {
            session.setAttribute("profileMessage", "Unable to update profile. Please try again.");
        }

        response.sendRedirect(request.getContextPath() + "/passenger_dashboard.jsp");
    }
}
