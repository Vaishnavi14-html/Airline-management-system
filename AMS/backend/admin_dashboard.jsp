<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.airline.dao.DBConnection" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.SQLException" %>
<%
    HttpSession session = request.getSession(false);
    if (session == null || !"admin".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/frontend/login.html");
        return;
    }
    String adminMessage = (String) session.getAttribute("adminMessage");
    session.removeAttribute("adminMessage");
    
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Admin Dashboard | AirwayPro</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="<%= request.getContextPath() %>/css/style.css" rel="stylesheet" />
</head>
<body>
  <nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
      <a class="navbar-brand" href="<%= request.getContextPath() %>/frontend/index.html">AirwayPro</a>
      <div class="collapse navbar-collapse">
        <ul class="navbar-nav ms-auto">
          <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/frontend/index.html">Home</a></li>
          <li class="nav-item"><a class="btn btn-outline-secondary" href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <section class="section bg-white">
    <div class="container">
      <% if (adminMessage != null) { %>
        <div class="alert alert-success"><%= adminMessage %></div>
      <% } %>
      <div class="row g-4">
        <div class="col-lg-4">
          <div class="card card-custom p-4">
            <h5>Add Flight</h5>
            <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
              <input type="hidden" name="action" value="addFlight" />
              <div class="mb-2"><input class="form-control" name="flight_number" placeholder="Flight Number" required /></div>
              <div class="mb-2"><input class="form-control" name="aircraft_id" placeholder="Aircraft ID" required /></div>
              <div class="mb-2"><input class="form-control" name="origin_airport_id" placeholder="Origin Airport ID" required /></div>
              <div class="mb-2"><input class="form-control" name="destination_airport_id" placeholder="Destination Airport ID" required /></div>
              <div class="mb-2"><input class="form-control" type="datetime-local" name="departure_time" required /></div>
              <div class="mb-2"><input class="form-control" type="datetime-local" name="arrival_time" required /></div>
              <div class="mb-2"><input class="form-control" type="number" name="duration_minutes" placeholder="Duration (minutes)" required /></div>
              <div class="mb-2"><input class="form-control" type="number" step="0.01" name="base_price" placeholder="Base Price" required /></div>
              <div class="mb-2"><input class="form-control" type="number" name="seats_total" placeholder="Total Seats" required /></div>
              <div class="mb-2"><input class="form-control" type="number" name="seats_available" placeholder="Available Seats" required /></div>
              <button class="btn btn-primary w-100">Add Flight</button>
            </form>
          </div>
          <div class="card card-custom p-4 mt-4">
            <h5>Add Airport</h5>
            <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
              <input type="hidden" name="action" value="addAirport" />
              <div class="mb-2"><input class="form-control" name="code" placeholder="Code e.g. BOM" required /></div>
              <div class="mb-2"><input class="form-control" name="city" placeholder="City" required /></div>
              <div class="mb-2"><input class="form-control" name="country" placeholder="Country" required /></div>
              <div class="mb-2"><input class="form-control" name="name" placeholder="Airport Name" required /></div>
              <button class="btn btn-primary w-100">Add Airport</button>
            </form>
          </div>
          <div class="card card-custom p-4 mt-4">
            <h5>Add Aircraft</h5>
            <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
              <input type="hidden" name="action" value="addAircraft" />
              <div class="mb-2"><input class="form-control" name="model" placeholder="Model" required /></div>
              <div class="mb-2"><input class="form-control" type="number" name="capacity" placeholder="Capacity" required /></div>
              <div class="mb-2"><input class="form-control" name="manufacturer" placeholder="Manufacturer" required /></div>
              <div class="mb-2"><input class="form-control" name="registration" placeholder="Registration" required /></div>
              <button class="btn btn-primary w-100">Add Aircraft</button>
            </form>
          </div>
          <div class="card card-custom p-4 mt-4">
            <h5>Add Crew</h5>
            <form method="post" action="<%= request.getContextPath() %>/AdminServlet">
              <input type="hidden" name="action" value="addCrew" />
              <div class="mb-2"><input class="form-control" name="full_name" placeholder="Crew Name" required /></div>
              <div class="mb-2"><input class="form-control" name="role" placeholder="Role" required /></div>
              <div class="mb-2"><input class="form-control" type="number" name="experience_years" placeholder="Experience Years" required /></div>
              <button class="btn btn-primary w-100">Add Crew</button>
            </form>
          </div>
        </div>
        <div class="col-lg-8">
          <div class="card card-custom p-4 mb-4">
            <h5>Flights</h5>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead>
                  <tr><th>ID</th><th>Flight</th><th>Route</th><th>Departure</th><th>Arrival</th><th>Price</th><th>Seats</th><th>Action</th></tr>
                </thead>
                <tbody>
                  <%
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement("SELECT f.flight_id, f.flight_number, f.departure_time, f.arrival_time, f.base_price, f.seats_available, oa.code AS origin_code, da.code AS dest_code FROM Flight f JOIN Airport oa ON f.origin_airport_id = oa.airport_id JOIN Airport da ON f.destination_airport_id = da.airport_id")) {
                        try (ResultSet flightRs = ps.executeQuery()) {
                            while (flightRs.next()) {
                  %>
                    <tr>
                      <td><%= flightRs.getInt("flight_id") %></td>
                      <td><%= flightRs.getString("flight_number") %></td>
                      <td><%= flightRs.getString("origin_code") %> - <%= flightRs.getString("dest_code") %></td>
                      <td><%= flightRs.getString("departure_time") %></td>
                      <td><%= flightRs.getString("arrival_time") %></td>
                      <td>₹<%= flightRs.getDouble("base_price") %></td>
                      <td><%= flightRs.getInt("seats_available") %></td>
                      <td>
                        <form method="post" action="<%= request.getContextPath() %>/AdminServlet" style="display:inline-block;">
                          <input type="hidden" name="action" value="deleteFlight" />
                          <input type="hidden" name="flight_id" value="<%= flightRs.getInt("flight_id") %>" />
                          <button class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                      </td>
                    </tr>
                  <%      }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                  %>
                </tbody>
              </table>
            </div>
          </div>
          <div class="card card-custom p-4 mb-4">
            <h5>Airports</h5>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead><tr><th>ID</th><th>Code</th><th>Name</th><th>City</th><th>Country</th><th>Action</th></tr></thead>
                <tbody>
                  <%
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement("SELECT * FROM Airport")) {
                        try (ResultSet airportRs = ps.executeQuery()) {
                            while (airportRs.next()) {
                  %>
                    <tr>
                      <td><%= airportRs.getInt("airport_id") %></td>
                      <td><%= airportRs.getString("code") %></td>
                      <td><%= airportRs.getString("name") %></td>
                      <td><%= airportRs.getString("city") %></td>
                      <td><%= airportRs.getString("country") %></td>
                      <td>
                        <form method="post" action="<%= request.getContextPath() %>/AdminServlet" style="display:inline-block;">
                          <input type="hidden" name="action" value="deleteAirport" />
                          <input type="hidden" name="airport_id" value="<%= airportRs.getInt("airport_id") %>" />
                          <button class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                      </td>
                    </tr>
                  <%      }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                  %>
                </tbody>
              </table>
            </div>
          </div>
          <div class="card card-custom p-4 mb-4">
            <h5>Aircraft</h5>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead><tr><th>ID</th><th>Model</th><th>Registration</th><th>Capacity</th><th>Manufacturer</th><th>Action</th></tr></thead>
                <tbody>
                  <%
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement("SELECT * FROM Aircraft")) {
                        try (ResultSet aircraftRs = ps.executeQuery()) {
                            while (aircraftRs.next()) {
                  %>
                    <tr>
                      <td><%= aircraftRs.getInt("aircraft_id") %></td>
                      <td><%= aircraftRs.getString("model") %></td>
                      <td><%= aircraftRs.getString("registration") %></td>
                      <td><%= aircraftRs.getInt("capacity") %></td>
                      <td><%= aircraftRs.getString("manufacturer") %></td>
                      <td>
                        <form method="post" action="<%= request.getContextPath() %>/AdminServlet" style="display:inline-block;">
                          <input type="hidden" name="action" value="deleteAircraft" />
                          <input type="hidden" name="aircraft_id" value="<%= aircraftRs.getInt("aircraft_id") %>" />
                          <button class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                      </td>
                    </tr>
                  <%      }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                  %>
                </tbody>
              </table>
            </div>
          </div>
          <div class="card card-custom p-4 mb-4">
            <h5>Crew</h5>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead><tr><th>ID</th><th>Name</th><th>Role</th><th>Experience</th><th>Action</th></tr></thead>
                <tbody>
                  <%
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement("SELECT * FROM Crew")) {
                        try (ResultSet crewRs = ps.executeQuery()) {
                            while (crewRs.next()) {
                  %>
                    <tr>
                      <td><%= crewRs.getInt("crew_id") %></td>
                      <td><%= crewRs.getString("full_name") %></td>
                      <td><%= crewRs.getString("role") %></td>
                      <td><%= crewRs.getInt("experience_years") %> yrs</td>
                      <td>
                        <form method="post" action="<%= request.getContextPath() %>/AdminServlet" style="display:inline-block;">
                          <input type="hidden" name="action" value="deleteCrew" />
                          <input type="hidden" name="crew_id" value="<%= crewRs.getInt("crew_id") %>" />
                          <button class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                      </td>
                    </tr>
                  <%      }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                  %>
                </tbody>
              </table>
            </div>
          </div>
          <div class="card card-custom p-4 mb-4">
            <h5>Bookings</h5>
            <div class="table-responsive">
              <table class="table table-hover">
                <thead><tr><th>Ref</th><th>Passenger</th><th>Flight</th><th>Seat</th><th>Class</th><th>Date</th><th>Status</th></tr></thead>
                <tbody>
                  <%
                    try (Connection conn = DBConnection.getConnection();
                         PreparedStatement ps = conn.prepareStatement("SELECT booking_reference, passenger_id, flight_id, seat_number, travel_class, booking_date, status FROM Booking ORDER BY booking_date DESC")) {
                        try (ResultSet bookingRs = ps.executeQuery()) {
                            while (bookingRs.next()) {
                  %>
                    <tr>
                      <td><%= bookingRs.getString("booking_reference") %></td>
                      <td><%= bookingRs.getInt("passenger_id") %></td>
                      <td><%= bookingRs.getInt("flight_id") %></td>
                      <td><%= bookingRs.getString("seat_number") %></td>
                      <td><%= bookingRs.getString("travel_class") %></td>
                      <td><%= bookingRs.getString("booking_date") %></td>
                      <td><%= bookingRs.getString("status") %></td>
                    </tr>
                  <%      }
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                  %>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
  <footer>
    <div class="container text-center"><p class="mb-0">© 2026 AirwayPro.</p></div>
  </footer>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>