<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.airline.models.Flight" %>
<%
    List<Flight> flights = (List<Flight>) request.getAttribute("flights");
    String origin = (String) request.getAttribute("origin");
    String destination = (String) request.getAttribute("destination");
    String departure = (String) request.getAttribute("departure");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Search Results | AirwayPro</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="../../css/style.css" rel="stylesheet" />
</head>
<body>
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="../../frontend/index.html">AirwayPro</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navMenu">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="../../frontend/index.html">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="../../frontend/flights.html">Flights</a></li>
                    <li class="nav-item"><a class="btn btn-primary ms-3" href="LogoutServlet">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <section class="section">
        <div class="container">
            <div class="row mb-4">
                <div class="col-lg-8">
                    <h2>Flight Search Results</h2>
                    <p class="text-muted">
                        <span class="badge bg-primary"><%= origin %></span> 
                        <i class="bi bi-arrow-right"></i>
                        <span class="badge bg-primary"><%= destination %></span> 
                        on <%= departure %>
                    </p>
                </div>
            </div>

            <% if (flights != null && flights.size() > 0) { %>
                <div class="row g-3">
                    <% for (Flight flight : flights) { %>
                        <div class="col-lg-12">
                            <div class="card card-custom p-4">
                                <div class="row align-items-center">
                                    <div class="col-md-3">
                                        <h5><%= flight.getFlightNumber() %></h5>
                                        <p class="text-muted mb-0"><%= flight.getOriginCode() %> - <%= flight.getDestinationCode() %></p>
                                    </div>
                                    <div class="col-md-3">
                                        <p class="mb-0"><strong><%= flight.getDepartureTime() %></strong></p>
                                        <p class="text-muted mb-0">Departure</p>
                                    </div>
                                    <div class="col-md-2">
                                        <p class="mb-0"><strong><%= flight.getDurationMinutes() %> mins</strong></p>
                                        <p class="text-muted mb-0">Duration</p>
                                    </div>
                                    <div class="col-md-2">
                                        <p class="mb-0"><strong>₹<%= String.format("%.2f", flight.getBasePrice()) %></strong></p>
                                        <p class="text-muted mb-0">Price</p>
                                    </div>
                                    <div class="col-md-2 text-end">
                                        <% if (flight.getSeatsAvailable() > 0) { %>
                                            <form action="booking.jsp" method="get" style="display:inline;">
                                                <input type="hidden" name="flight_id" value="<%= flight.getFlightId() %>" />
                                                <button type="submit" class="btn btn-primary btn-sm">Select</button>
                                            </form>
                                        <% } else { %>
                                            <span class="badge bg-danger">Full</span>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="alert alert-info">
                    <i class="bi bi-info-circle"></i> No flights found for this route and date. Please try a different search.
                </div>
            <% } %>
        </div>
    </section>

    <footer>
        <div class="container text-center">
            <p class="mb-0">© 2026 AirwayPro. All rights reserved.</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
