<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.airline.dao.BookingDAO" %>
<%@ page import="com.airline.models.Booking" %>
<%@ page import="java.util.List" %>
<%
    HttpSession session = request.getSession(false);
    if (session == null || !"passenger".equals(session.getAttribute("userRole"))) {
        response.sendRedirect(request.getContextPath() + "/frontend/login.html");
        return;
    }
    int passengerId = (Integer) session.getAttribute("passengerId");
    String name = (String) session.getAttribute("userName");
    String email = (String) session.getAttribute("userEmail");
    String profileMessage = (String) session.getAttribute("profileMessage");
    session.removeAttribute("profileMessage");
    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> bookings = bookingDAO.getPassengerBookings(passengerId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Passenger Dashboard | AirwayPro</title>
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
          <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/frontend/flights.html">Flights</a></li>
          <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/frontend/contact.html">Contact</a></li>
          <li class="nav-item"><a class="btn btn-outline-secondary" href="<%= request.getContextPath() %>/LogoutServlet">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <section class="section bg-white">
    <div class="container">
      <div class="row g-4">
        <div class="col-lg-4">
          <div class="card card-custom p-4">
            <h4>Welcome, <%= name %></h4>
            <p class="text-muted mb-0">Email: <%= email %></p>
          </div>
          <div class="card card-custom p-4 mt-4">
            <h5>Update Profile</h5>
            <% if (profileMessage != null) { %>
              <div class="alert alert-success"><%= profileMessage %></div>
            <% } %>
            <form method="post" action="<%= request.getContextPath() %>/ProfileServlet">
              <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="full_name" class="form-control" value="<%= name %>" />
              </div>
              <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" value="<%= email %>" />
              </div>
              <div class="mb-3">
                <label class="form-label">Phone</label>
                <input type="text" name="phone" class="form-control" placeholder="Update phone" />
              </div>
              <button type="submit" class="btn btn-primary w-100">Save Changes</button>
            </form>
          </div>
        </div>
        <div class="col-lg-8">
          <div class="card card-custom p-4">
            <h4>My Bookings</h4>
            <% if (bookings.isEmpty()) { %>
              <p class="text-muted">You have no bookings yet. Search flights to book your next trip.</p>
            <% } else { %>
              <div class="table-responsive">
                <table class="table table-borderless table-striped">
                  <thead>
                    <tr>
                      <th>Booking Ref</th>
                      <th>Flight ID</th>
                      <th>Seat</th>
                      <th>Class</th>
                      <th>Status</th>
                      <th>Date</th>
                    </tr>
                  </thead>
                  <tbody>
                    <% for (Booking booking : bookings) { %>
                      <tr>
                        <td><%= booking.getBookingReference() %></td>
                        <td><%= booking.getFlightId() %></td>
                        <td><%= booking.getSeatNumber() %></td>
                        <td><%= booking.getTravelClass() %></td>
                        <td><span class="badge bg-success"><%= booking.getStatus() %></span></td>
                        <td><%= booking.getBookingDate() %></td>
                      </tr>
                    <% } %>
                  </tbody>
                </table>
              </div>
            <% } %>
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