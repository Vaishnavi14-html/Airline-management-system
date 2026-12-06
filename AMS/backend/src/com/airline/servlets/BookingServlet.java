package com.airline.servlets;

import java.io.IOException;
import java.util.Random;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.airline.dao.BookingDAO;
import com.airline.dao.FlightDAO;
import com.airline.models.Booking;
import com.airline.models.Flight;

/**
 * BookingServlet handles flight booking creation
 */
@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("passengerId") == null) {
            response.sendRedirect(request.getContextPath() + "/frontend/login.html");
            return;
        }
        
        int passengerId = (int) session.getAttribute("passengerId");
        int flightId = Integer.parseInt(request.getParameter("flight_id"));
        String seatNumber = request.getParameter("seat");
        String travelClass = request.getParameter("class");
        
        // Generate unique booking reference
        String bookingRef = "BOOK" + System.currentTimeMillis();
        
        // Create booking
        Booking booking = new Booking(bookingRef, passengerId, flightId, seatNumber, travelClass);
        BookingDAO bookingDAO = new BookingDAO();
        
        if (bookingDAO.createBooking(booking)) {
            // Store booking reference in session for confirmation page
            session.setAttribute("bookingReference", bookingRef);
            session.setAttribute("bookingFlightId", flightId);
            
            response.sendRedirect(request.getContextPath() + "/booking_confirmation.jsp?ref=" + bookingRef);
        } else {
            request.setAttribute("error", "Booking failed. Please try again.");
            request.getRequestDispatcher("/booking.jsp").forward(request, response);
        }
    }
}
