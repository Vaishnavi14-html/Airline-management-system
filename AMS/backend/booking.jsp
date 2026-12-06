<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.airline.dao.FlightDAO" %>
<%@ page import="com.airline.models.Flight" %>
<%
    String flightIdParam = request.getParameter("flight_id");
    if (flightIdParam == null) {
        response.sendRedirect(request.getContextPath() + "/frontend/flights.html");
        return;
    }
    int flightId = Integer.parseInt(flightIdParam);
    FlightDAO flightDAO = new FlightDAO();
    Flight flight = flightDAO.getFlightById(flightId);
    if (flight == null) {
        response.sendRedirect(request.getContextPath() + "/frontend/flights.html");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Booking | AirwayPro</title>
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
      <div class="collapse navbar-collapse"></div>
    </div>
  </nav>
  <section class="section bg-white">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-lg-8">
          <div class="card card-custom p-4">
            <h4 class="mb-4">Confirm Your Booking</h4>
            <p class="text-muted">Flight <strong><%= flight.getFlightNumber() %></strong> from <%= flight.getOriginCode() %> to <%= flight.getDestinationCode() %>.</p>
            <div class="mb-4">
              <div class="row">
                <div class="col-md-4"><strong>Departure</strong><br/><%= flight.getDepartureTime() %></div>
                <div class="col-md-4"><strong>Arrival</strong><br/><%= flight.getArrivalTime() %></div>
                <div class="col-md-4"><strong>Price</strong><br/>₹<%= flight.getBasePrice() %></div>
              </div>
            </div>
            <form method="post" action="<%= request.getContextPath() %>/BookingServlet" onsubmit="return validateBooking();">
              <input type="hidden" name="flight_id" value="<%= flight.getFlightId() %>" />
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="form-label">Passenger Name</label>
                  <input type="text" id="passengerName" name="passenger_name" class="form-control" placeholder="Full name" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Email</label>
                  <input type="email" id="passengerEmail" name="passenger_email" class="form-control" placeholder="your@email.com" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Phone</label>
                  <input type="tel" id="passengerPhone" name="passenger_phone" class="form-control" placeholder="9876543210" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Seat Number</label>
                  <input type="text" id="seatNumber" name="seat" class="form-control" placeholder="e.g. 12A" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Class</label>
                  <select name="class" class="form-select">
                    <option value="Economy">Economy</option>
                    <option value="Business">Business</option>
                    <option value="First">First</option>
                  </select>
                </div>
              </div>
              <div class="mt-4 text-end">
                <button type="submit" class="btn btn-primary">Confirm Booking</button>
              </div>
            </form>
          </div>
        </div>
      </div>
    </div>
  </section>
  <footer>
    <div class="container text-center"><p class="mb-0">© 2026 AirwayPro.</p></div>
  </footer>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script src="<%= request.getContextPath() %>/js/main.js"></script>
</body>
</html>