package com.airline.models;

/**
 * Booking model representing a flight booking
 */
public class Booking {
    private int bookingId;
    private String bookingReference;
    private int passengerId;
    private int flightId;
    private String seatNumber;
    private String travelClass;
    private String bookingDate;
    private String status;
    
    public Booking() {}
    
    public Booking(String bookingReference, int passengerId, int flightId, 
                   String seatNumber, String travelClass) {
        this.bookingReference = bookingReference;
        this.passengerId = passengerId;
        this.flightId = flightId;
        this.seatNumber = seatNumber;
        this.travelClass = travelClass;
    }
    
    public int getBookingId() { return bookingId; }
    public void setBookingId(int id) { this.bookingId = id; }
    
    public String getBookingReference() { return bookingReference; }
    public void setBookingReference(String ref) { this.bookingReference = ref; }
    
    public int getPassengerId() { return passengerId; }
    public void setPassengerId(int id) { this.passengerId = id; }
    
    public int getFlightId() { return flightId; }
    public void setFlightId(int id) { this.flightId = id; }
    
    public String getSeatNumber() { return seatNumber; }
    public void setSeatNumber(String seat) { this.seatNumber = seat; }
    
    public String getTravelClass() { return travelClass; }
    public void setTravelClass(String travelClass) { this.travelClass = travelClass; }
    
    public String getBookingDate() { return bookingDate; }
    public void setBookingDate(String date) { this.bookingDate = date; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
