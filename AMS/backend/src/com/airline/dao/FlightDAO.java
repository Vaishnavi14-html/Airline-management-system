package com.airline.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import com.airline.models.Flight;
import com.airline.utils.DBConnector;

/**
 * Data Access Object for Flight operations
 */
public class FlightDAO {
    
    /**
     * Search flights by origin, destination and date
     */
    public List<Flight> searchFlights(String originCode, String destCode, String date) {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT f.*, a1.code as origin_code, a2.code as dest_code " +
                     "FROM Flight f " +
                     "JOIN Airport a1 ON f.origin_airport_id = a1.airport_id " +
                     "JOIN Airport a2 ON f.destination_airport_id = a2.airport_id " +
                     "WHERE a1.code = ? AND a2.code = ? AND DATE(f.departure_time) = ?";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, originCode);
            ps.setString(2, destCode);
            ps.setString(3, date);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Flight flight = new Flight();
                flight.setFlightId(rs.getInt("flight_id"));
                flight.setFlightNumber(rs.getString("flight_number"));
                flight.setAircraftId(rs.getInt("aircraft_id"));
                flight.setOriginAirportId(rs.getInt("origin_airport_id"));
                flight.setDestinationAirportId(rs.getInt("destination_airport_id"));
                flight.setDepartureTime(rs.getString("departure_time"));
                flight.setArrivalTime(rs.getString("arrival_time"));
                flight.setDurationMinutes(rs.getInt("duration_minutes"));
                flight.setBasePrice(rs.getDouble("base_price"));
                flight.setSeatsTotal(rs.getInt("seats_total"));
                flight.setSeatsAvailable(rs.getInt("seats_available"));
                flight.setStatus(rs.getString("status"));
                flight.setOriginCode(rs.getString("origin_code"));
                flight.setDestinationCode(rs.getString("dest_code"));
                flights.add(flight);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flights;
    }
    
    /**
     * Get flight by ID
     */
    public Flight getFlightById(int flightId) {
        String sql = "SELECT f.*, a1.code as origin_code, a2.code as dest_code " +
                     "FROM Flight f " +
                     "JOIN Airport a1 ON f.origin_airport_id = a1.airport_id " +
                     "JOIN Airport a2 ON f.destination_airport_id = a2.airport_id " +
                     "WHERE f.flight_id = ?";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, flightId);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                Flight flight = new Flight();
                flight.setFlightId(rs.getInt("flight_id"));
                flight.setFlightNumber(rs.getString("flight_number"));
                flight.setAircraftId(rs.getInt("aircraft_id"));
                flight.setOriginAirportId(rs.getInt("origin_airport_id"));
                flight.setDestinationAirportId(rs.getInt("destination_airport_id"));
                flight.setDepartureTime(rs.getString("departure_time"));
                flight.setArrivalTime(rs.getString("arrival_time"));
                flight.setDurationMinutes(rs.getInt("duration_minutes"));
                flight.setBasePrice(rs.getDouble("base_price"));
                flight.setSeatsTotal(rs.getInt("seats_total"));
                flight.setSeatsAvailable(rs.getInt("seats_available"));
                flight.setStatus(rs.getString("status"));
                flight.setOriginCode(rs.getString("origin_code"));
                flight.setDestinationCode(rs.getString("dest_code"));
                return flight;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    /**
     * Get all flights
     */
    public List<Flight> getAllFlights() {
        List<Flight> flights = new ArrayList<>();
        String sql = "SELECT f.*, a1.code as origin_code, a2.code as dest_code " +
                     "FROM Flight f " +
                     "JOIN Airport a1 ON f.origin_airport_id = a1.airport_id " +
                     "JOIN Airport a2 ON f.destination_airport_id = a2.airport_id";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Flight flight = new Flight();
                flight.setFlightId(rs.getInt("flight_id"));
                flight.setFlightNumber(rs.getString("flight_number"));
                flight.setAircraftId(rs.getInt("aircraft_id"));
                flight.setOriginAirportId(rs.getInt("origin_airport_id"));
                flight.setDestinationAirportId(rs.getInt("destination_airport_id"));
                flight.setDepartureTime(rs.getString("departure_time"));
                flight.setArrivalTime(rs.getString("arrival_time"));
                flight.setDurationMinutes(rs.getInt("duration_minutes"));
                flight.setBasePrice(rs.getDouble("base_price"));
                flight.setSeatsTotal(rs.getInt("seats_total"));
                flight.setSeatsAvailable(rs.getInt("seats_available"));
                flight.setStatus(rs.getString("status"));
                flight.setOriginCode(rs.getString("origin_code"));
                flight.setDestinationCode(rs.getString("dest_code"));
                flights.add(flight);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flights;
    }
    
    /**
     * Add a new flight
     */
    public boolean addFlight(Flight flight) {
        String sql = "INSERT INTO Flight (flight_number, aircraft_id, origin_airport_id, destination_airport_id, " +
                     "departure_time, arrival_time, duration_minutes, base_price, seats_total, seats_available) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnector.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, flight.getFlightNumber());
            ps.setInt(2, flight.getAircraftId());
            ps.setInt(3, flight.getOriginAirportId());
            ps.setInt(4, flight.getDestinationAirportId());
            ps.setString(5, flight.getDepartureTime());
            ps.setString(6, flight.getArrivalTime());
            ps.setInt(7, flight.getDurationMinutes());
            ps.setDouble(8, flight.getBasePrice());
            ps.setInt(9, flight.getSeatsTotal());
            ps.setInt(10, flight.getSeatsAvailable());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
