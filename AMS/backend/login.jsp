<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Login | AirwayPro</title>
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
        <div class="col-md-7 col-lg-6">
          <div class="form-section">
            <h2 class="mb-3">Login</h2>
            <p class="text-muted">Sign in as Passenger or Admin to access your account.</p>
            <% if (errorMessage != null) { %>
              <div class="alert alert-danger"><%= errorMessage %></div>
            <% } %>
            <form method="post" action="<%= request.getContextPath() %>/AuthServlet">
              <div class="mb-3">
                <label class="form-label">Username</label>
                <input type="text" class="form-control" name="username" placeholder="Username" />
              </div>
              <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" class="form-control" name="password" placeholder="Password" />
              </div>
              <div class="mb-3">
                <label class="form-label">Account Type</label>
                <select class="form-select" name="role">
                  <option value="passenger">Passenger</option>
                  <option value="admin">Admin</option>
                </select>
              </div>
              <button type="submit" name="action" value="login" class="btn btn-primary w-100">Sign In</button>
            </form>
            <div class="mt-4 text-center text-muted">
              New user? <a href="<%= request.getContextPath() %>/register.jsp">Create account</a>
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