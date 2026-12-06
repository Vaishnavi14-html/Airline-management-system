<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Register | AirwayPro</title>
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
  <section class="section">
    <div class="container">
      <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">
          <div class="form-section">
            <h2 class="mb-3">Passenger Registration</h2>
            <p class="text-muted">Create an account to book flights, view your profile, and manage travel details.</p>
            <% if (errorMessage != null) { %>
              <div class="alert alert-danger"><%= errorMessage %></div>
            <% } %>
            <form method="post" action="<%= request.getContextPath() %>/AuthServlet">
              <div class="row g-3">
                <div class="col-md-6">
                  <label class="form-label">Full Name</label>
                  <input type="text" name="full_name" class="form-control" placeholder="John Doe" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Username</label>
                  <input type="text" name="username" class="form-control" placeholder="johndoe" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Email</label>
                  <input type="email" name="email" class="form-control" placeholder="john@example.com" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Phone</label>
                  <input type="tel" name="phone" class="form-control" placeholder="9876543210" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Password</label>
                  <input type="password" name="password" class="form-control" placeholder="Enter password" />
                </div>
                <div class="col-md-6">
                  <label class="form-label">Date of Birth</label>
                  <input type="date" name="dob" class="form-control" />
                </div>
              </div>
              <div class="mt-4">
                <button type="submit" name="action" value="register" class="btn btn-primary w-100">Create Account</button>
              </div>
            </form>
            <div class="mt-4 text-center text-muted">
              Already registered? <a href="<%= request.getContextPath() %>/login.jsp">Sign in</a>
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