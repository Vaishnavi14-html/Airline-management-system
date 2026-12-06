package com.airline.servlets;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.airline.dao.FlightDAO;
import com.airline.models.Flight;

/**
 * SearchServlet handles flight search requests
 */
@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String origin = request.getParameter("origin");
        String destination = request.getParameter("destination");
        String departure = request.getParameter("departure");
        
        if (origin == null || destination == null || departure == null || origin.equals(destination)) {
            response.sendRedirect("frontend/flights.html");
            return;
        }
        
        // Search for available flights
        FlightDAO flightDAO = new FlightDAO();
        List<Flight> flights = flightDAO.searchFlights(origin, destination, departure);
        
        request.setAttribute("flights", flights);
        request.setAttribute("origin", origin);
        request.setAttribute("destination", destination);
        request.setAttribute("departure", departure);
        request.getRequestDispatcher("/search_results.jsp").forward(request, response);
    }
}
