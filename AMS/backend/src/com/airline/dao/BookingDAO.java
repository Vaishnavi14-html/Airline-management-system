package com.airline.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.airline.models.Booking;
import com.airline.utils.DBConnector;

/**
 * Data Access Object for Booking operations
 */
public class BookingDAO {
    
    /**
     * Create a new booking
     */
    public boolean createBooking(Booking booking) {
        String sql = "INSERT INTO Booking (booking_reference, passenger_id, flight_id, seat_number, travel_class, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, booking.getBookingReference());
            ps.setInt(2, booking.getPassengerId());
            ps.setInt(3, booking.getFlightId());
            ps.setString(4, booking.getSeatNumber());
            ps.setString(5, booking.getTravelClass());
            ps.setString(6, "Confirmed");
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get bookings for a passenger
     */
    public List<Booking> getPassengerBookings(int passengerId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM Booking WHERE passenger_id = ? ORDER BY booking_date DESC";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, passengerId);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setBookingReference(rs.getString("booking_reference"));
                booking.setPassengerId(rs.getInt("passenger_id"));
                booking.setFlightId(rs.getInt("flight_id"));
                booking.setSeatNumber(rs.getString("seat_number"));
                booking.setTravelClass(rs.getString("travel_class"));
                booking.setBookingDate(rs.getString("booking_date"));
                booking.setStatus(rs.getString("status"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    /**
     * Get all bookings
     */
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT * FROM Booking ORDER BY booking_date DESC";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setBookingReference(rs.getString("booking_reference"));
                booking.setPassengerId(rs.getInt("passenger_id"));
                booking.setFlightId(rs.getInt("flight_id"));
                booking.setSeatNumber(rs.getString("seat_number"));
                booking.setTravelClass(rs.getString("travel_class"));
                booking.setBookingDate(rs.getString("booking_date"));
                booking.setStatus(rs.getString("status"));
                bookings.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }
    
    /**
     * Get booking by reference
     */
    public Booking getBookingByReference(String reference) {
        String sql = "SELECT * FROM Booking WHERE booking_reference = ?";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, reference);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("booking_id"));
                booking.setBookingReference(rs.getString("booking_reference"));
                booking.setPassengerId(rs.getInt("passenger_id"));
                booking.setFlightId(rs.getInt("flight_id"));
                booking.setSeatNumber(rs.getString("seat_number"));
                booking.setTravelClass(rs.getString("travel_class"));
                booking.setBookingDate(rs.getString("booking_date"));
                booking.setStatus(rs.getString("status"));
                return booking;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
