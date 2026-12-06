<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.airline.dao.FlightDAO" %>
<%@ page import="com.airline.models.Flight" %>
<%
    String bookingRef = request.getParameter("ref");
    HttpSession session = request.getSession(false);
    if (session == null || bookingRef == null) {
        response.sendRedirect(request.getContextPath() + "/frontend/flights.html");
        return;
    }
    Integer flightId = (Integer) session.getAttribute("bookingFlightId");
    FlightDAO flightDAO = new FlightDAO();
    Flight flight = flightDAO.getFlightById(flightId == null ? 0 : flightId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Booking Confirmation | AirwayPro</title>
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
    </div>
  </nav>
  <section class="section bg-white">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-lg-8">
          <div class="card card-custom p-4">
            <h4>Booking Confirmed</h4>
            <p class="text-muted">Your booking reference is <strong><%= bookingRef %></strong>.</p>
            <% if (flight != null) { %>
              <p class="mb-3">Flight <strong><%= flight.getFlightNumber() %></strong> from <%= flight.getOriginCode() %> to <%= flight.getDestinationCode() %>.</p>
              <p class="mb-3">Departure: <%= flight.getDepartureTime() %></p>
            <% } %>
            <p class="mb-3">Please complete payment to secure your reservation.</p>
            <form method="post" action="<%= request.getContextPath() %>/PaymentServlet">
              <input type="hidden" name="amount" value="<%= flight != null ? flight.getBasePrice() : 0 %>" />
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="form-label">Card Number</label>
                  <input type="text" name="card_number" class="form-control" maxlength="16" placeholder="1111222233334444" />
                </div>
                <div class="col-md-3">
                  <label class="form-label">CVV</label>
                  <input type="text" name="cvv" class="form-control" maxlength="3" placeholder="123" />
                </div>
                <div class="col-md-3">
                  <label class="form-label">Amount</label>
                  <input type="text" class="form-control" value="₹<%= flight != null ? String.format("%.2f", flight.getBasePrice()) : "0.00" %>" readonly />
                </div>
              </div>
              <div class="mt-4 text-end">
                <button type="submit" class="btn btn-primary">Pay Now</button>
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
</body>
</html>