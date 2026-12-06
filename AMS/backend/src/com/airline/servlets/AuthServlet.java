package com.airline.servlets;

import com.airline.dao.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if ("login".equals(action)) {
            handleLogin(request, response);
        } else if ("register".equals(action)) {
            handleRegister(request, response);
        } else {
            response.sendRedirect("../frontend/login.html");
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        if (username == null || password == null || role == null) {
            response.sendRedirect("../frontend/login.html");
            return;
        }

        try (Connection connection = DBConnection.getConnection()) {
            if ("admin".equals(role)) {
                String sql = "SELECT admin_id, full_name, email FROM Admin WHERE username = ? AND password = ?";
                try (PreparedStatement stmt = connection.prepareStatement(sql)) {
                    stmt.setString(1, username);
                    stmt.setString(2, password);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        HttpSession session = request.getSession();
                        session.setAttribute("userRole", "admin");
                        session.setAttribute("userName", rs.getString("full_name"));
                        session.setAttribute("userEmail", rs.getString("email"));
                        response.sendRedirect(request.getContextPath() + "/admin_dashboard.jsp");
                        return;
                    }
                }
            } else {
                String sql = "SELECT passenger_id, full_name, email FROM Passenger WHERE username = ? AND password = ?";
                try (PreparedStatement stmt = connection.prepareStatement(sql)) {
                    stmt.setString(1, username);
                    stmt.setString(2, password);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        HttpSession session = request.getSession();
                        session.setAttribute("userRole", "passenger");
                        session.setAttribute("userName", rs.getString("full_name"));
                        session.setAttribute("userEmail", rs.getString("email"));
                        session.setAttribute("passengerId", rs.getInt("passenger_id"));
                        response.sendRedirect(request.getContextPath() + "/passenger_dashboard.jsp");
                        return;
                    }
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }

        request.setAttribute("errorMessage", "Invalid credentials. Please try again.");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String dob = request.getParameter("dob");

        if (username == null || password == null || fullName == null || email == null) {
            response.sendRedirect("../frontend/register.html");
            return;
        }

        String sql = "INSERT INTO Passenger (username, password, full_name, email, phone, date_of_birth) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection connection = DBConnection.getConnection(); PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, password);
            stmt.setString(3, fullName);
            stmt.setString(4, email);
            stmt.setString(5, phone);
            stmt.setString(6, dob);
            stmt.executeUpdate();
            response.sendRedirect("../frontend/login.html");
        } catch (SQLException ex) {
            ex.printStackTrace();
            request.setAttribute("errorMessage", "Registration failed, please choose a different username.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
