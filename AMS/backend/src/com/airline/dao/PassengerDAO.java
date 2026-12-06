package com.airline.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import com.airline.models.Passenger;
import com.airline.utils.DBConnector;

/**
 * Data Access Object for Passenger operations
 */
public class PassengerDAO {
    
    /**
     * Register a new passenger
     */
    public boolean registerPassenger(Passenger passenger, String password) {
        String sql = "INSERT INTO Passenger (username, password, full_name, email, phone, date_of_birth) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, passenger.getUsername());
            ps.setString(2, password);
            ps.setString(3, passenger.getFullName());
            ps.setString(4, passenger.getEmail());
            ps.setString(5, passenger.getPhone());
            ps.setString(6, passenger.getDateOfBirth());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Authenticate passenger login
     */
    public Passenger authenticatePassenger(String username, String password) {
        String sql = "SELECT * FROM Passenger WHERE username = ? AND password = ?";
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Passenger passenger = new Passenger();
                passenger.setPassengerId(rs.getInt("passenger_id"));
                passenger.setUsername(rs.getString("username"));
                passenger.setFullName(rs.getString("full_name"));
                passenger.setEmail(rs.getString("email"));
                passenger.setPhone(rs.getString("phone"));
                passenger.setDateOfBirth(rs.getString("date_of_birth"));
                return passenger;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Get passenger by ID
     */
    public Passenger getPassengerById(int passengerId) {
        String sql = "SELECT * FROM Passenger WHERE passenger_id = ?";
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, passengerId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Passenger passenger = new Passenger();
                passenger.setPassengerId(rs.getInt("passenger_id"));
                passenger.setUsername(rs.getString("username"));
                passenger.setFullName(rs.getString("full_name"));
                passenger.setEmail(rs.getString("email"));
                passenger.setPhone(rs.getString("phone"));
                passenger.setDateOfBirth(rs.getString("date_of_birth"));
                return passenger;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Check if username already exists
     */
    public boolean usernameExists(String username) {
        String sql = "SELECT COUNT(*) FROM Passenger WHERE username = ?";
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    /**
     * Update passenger profile details
     */
    public boolean updatePassenger(int passengerId, String fullName, String email, String phone) {
        String sql = "UPDATE Passenger SET full_name = ?, email = ?, phone = ? WHERE passenger_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setInt(4, passengerId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

