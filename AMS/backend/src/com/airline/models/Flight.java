package com.airline.models;

/**
 * Flight model representing an available flight
 */
public class Flight {
    private int flightId;
    private String flightNumber;
    private int aircraftId;
    private int originAirportId;
    private int destinationAirportId;
    private String departureTime;
    private String arrivalTime;
    private int durationMinutes;
    private double basePrice;
    private int seatsTotal;
    private int seatsAvailable;
    private String status;
    private String originCode;
    private String destinationCode;
    
    public Flight() {}
    
    public Flight(String flightNumber, int aircraftId, int originAirportId, 
                  int destinationAirportId, String departureTime, String arrivalTime,
                  int durationMinutes, double basePrice, int seatsTotal, int seatsAvailable) {
        this.flightNumber = flightNumber;
        this.aircraftId = aircraftId;
        this.originAirportId = originAirportId;
        this.destinationAirportId = destinationAirportId;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.durationMinutes = durationMinutes;
        this.basePrice = basePrice;
        this.seatsTotal = seatsTotal;
        this.seatsAvailable = seatsAvailable;
    }
    
    public int getFlightId() { return flightId; }
    public void setFlightId(int id) { this.flightId = id; }
    
    public String getFlightNumber() { return flightNumber; }
    public void setFlightNumber(String number) { this.flightNumber = number; }
    
    public int getAircraftId() { return aircraftId; }
    public void setAircraftId(int id) { this.aircraftId = id; }
    
    public int getOriginAirportId() { return originAirportId; }
    public void setOriginAirportId(int id) { this.originAirportId = id; }
    
    public int getDestinationAirportId() { return destinationAirportId; }
    public void setDestinationAirportId(int id) { this.destinationAirportId = id; }
    
    public String getDepartureTime() { return departureTime; }
    public void setDepartureTime(String time) { this.departureTime = time; }
    
    public String getArrivalTime() { return arrivalTime; }
    public void setArrivalTime(String time) { this.arrivalTime = time; }
    
    public int getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(int duration) { this.durationMinutes = duration; }
    
    public double getBasePrice() { return basePrice; }
    public void setBasePrice(double price) { this.basePrice = price; }
    
    public int getSeatsTotal() { return seatsTotal; }
    public void setSeatsTotal(int seats) { this.seatsTotal = seats; }
    
    public int getSeatsAvailable() { return seatsAvailable; }
    public void setSeatsAvailable(int seats) { this.seatsAvailable = seats; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getOriginCode() { return originCode; }
    public void setOriginCode(String code) { this.originCode = code; }
    
    public String getDestinationCode() { return destinationCode; }
    public void setDestinationCode(String code) { this.destinationCode = code; }
}
