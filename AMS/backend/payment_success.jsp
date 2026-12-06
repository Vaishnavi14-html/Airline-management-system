<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String bookingRef = request.getParameter("ref");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Payment Success | AirwayPro</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet" />
  <link href="<%= request.getContextPath() %>/css/style.css" rel="stylesheet" />
</head>
<body>
  <section class="section bg-white">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-lg-8">
          <div class="card card-custom p-4 text-center">
            <div class="mb-4 text-primary"><i class="bi bi-check-circle-fill fs-1"></i></div>
            <h3>Payment Successful</h3>
            <p class="text-muted">Your booking reference <strong><%= bookingRef %></strong> has been confirmed.</p>
            <a class="btn btn-primary mt-3" href="<%= request.getContextPath() %>/passenger_dashboard.jsp">Go to Dashboard</a>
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