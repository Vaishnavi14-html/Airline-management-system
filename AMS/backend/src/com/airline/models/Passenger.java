package com.airline.models;

/**
 * Passenger model representing a user account
 */
public class Passenger {
    private int passengerId;
    private String username;
    private String fullName;
    private String email;
    private String phone;
    private String dateOfBirth;
    
    public Passenger() {}
    
    public Passenger(String username, String fullName, String email, String phone, String dateOfBirth) {
        this.username = username;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.dateOfBirth = dateOfBirth;
    }
    
    public int getPassengerId() { return passengerId; }
    public void setPassengerId(int id) { this.passengerId = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dob) { this.dateOfBirth = dob; }
}
