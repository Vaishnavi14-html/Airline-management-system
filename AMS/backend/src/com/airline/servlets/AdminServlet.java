package com.airline.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.airline.dao.DBConnection;

/**
 * AdminServlet handles admin actions for flights, airports, aircraft, crew, and bookings.
 */
@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
            response.sendRedirect(request.getContextPath() + "/frontend/login.html");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String message = "Action completed successfully.";

        try (Connection connection = DBConnection.getConnection()) {
            if ("addFlight".equals(action)) {
                addFlight(request, connection);
                message = "Flight added successfully.";
            } else if ("deleteFlight".equals(action)) {
                deleteById(connection, "Flight", "flight_id", request.getParameter("flight_id"));
                message = "Flight deleted successfully.";
            } else if ("addAirport".equals(action)) {
                addAirport(request, connection);
                message = "Airport added successfully.";
            } else if ("deleteAirport".equals(action)) {
                deleteById(connection, "Airport", "airport_id", request.getParameter("airport_id"));
                message = "Airport deleted successfully.";
            } else if ("addAircraft".equals(action)) {
                addAircraft(request, connection);
                message = "Aircraft added successfully.";
            } else if ("deleteAircraft".equals(action)) {
                deleteById(connection, "Aircraft", "aircraft_id", request.getParameter("aircraft_id"));
                message = "Aircraft deleted successfully.";
            } else if ("addCrew".equals(action)) {
                addCrew(request, connection);
                message = "Crew member added successfully.";
            } else if ("deleteCrew".equals(action)) {
                deleteById(connection, "Crew", "crew_id", request.getParameter("crew_id"));
                message = "Crew member deleted successfully.";
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
            message = "Admin action failed. Please try again.";
        }

        session.setAttribute("adminMessage", message);
        response.sendRedirect(request.getContextPath() + "/admin_dashboard.jsp");
    }

    private void addFlight(HttpServletRequest request, Connection connection) throws SQLException {
        String sql = "INSERT INTO Flight (flight_number, aircraft_id, origin_airport_id, destination_airport_id, " +
                "departure_time, arrival_time, duration_minutes, base_price, seats_total, seats_available) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, request.getParameter("flight_number"));
            stmt.setInt(2, Integer.parseInt(request.getParameter("aircraft_id")));
            stmt.setInt(3, Integer.parseInt(request.getParameter("origin_airport_id")));
            stmt.setInt(4, Integer.parseInt(request.getParameter("destination_airport_id")));
            stmt.setString(5, request.getParameter("departure_time"));
            stmt.setString(6, request.getParameter("arrival_time"));
            stmt.setInt(7, Integer.parseInt(request.getParameter("duration_minutes")));
            stmt.setDouble(8, Double.parseDouble(request.getParameter("base_price")));
            stmt.setInt(9, Integer.parseInt(request.getParameter("seats_total")));
            stmt.setInt(10, Integer.parseInt(request.getParameter("seats_available")));
            stmt.executeUpdate();
        }
    }

    private void addAirport(HttpServletRequest request, Connection connection) throws SQLException {
        String sql = "INSERT INTO Airport (code, city, country, name) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, request.getParameter("code"));
            stmt.setString(2, request.getParameter("city"));
            stmt.setString(3, request.getParameter("country"));
            stmt.setString(4, request.getParameter("name"));
            stmt.executeUpdate();
        }
    }

    private void addAircraft(HttpServletRequest request, Connection connection) throws SQLException {
        String sql = "INSERT INTO Aircraft (model, capacity, manufacturer, registration) VALUES (?, ?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, request.getParameter("model"));
            stmt.setInt(2, Integer.parseInt(request.getParameter("capacity")));
            stmt.setString(3, request.getParameter("manufacturer"));
            stmt.setString(4, request.getParameter("registration"));
            stmt.executeUpdate();
        }
    }

    private void addCrew(HttpServletRequest request, Connection connection) throws SQLException {
        String sql = "INSERT INTO Crew (full_name, role, experience_years) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, request.getParameter("full_name"));
            stmt.setString(2, request.getParameter("role"));
            stmt.setInt(3, Integer.parseInt(request.getParameter("experience_years")));
            stmt.executeUpdate();
        }
    }

    private void deleteById(Connection connection, String table, String idColumn, String idValue) throws SQLException {
        String sql = "DELETE FROM " + table + " WHERE " + idColumn + " = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, Integer.parseInt(idValue));
            stmt.executeUpdate();
        }
    }
}
