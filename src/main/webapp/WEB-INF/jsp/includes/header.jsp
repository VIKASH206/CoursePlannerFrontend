<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>AI Course Planner</title>

  <!-- Bootstrap 5 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Custom CSS -->
  <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">

  <!-- jQuery + Bootstrap JS -->
  <script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <!-- Common JS -->
  <script src="${pageContext.request.contextPath}/js/common.js"></script>

  <style>
    /* Dark Mode Styles */
    body.dark-mode {
      background-color: #121212;
      color: #ffffff;
    }
    body.dark-mode .navbar {
      background-color: #1f1f1f !important;
    }
    body.dark-mode .card {
      background-color: #1f1f1f;
      color: #ffffff;
    }
    body.dark-mode .list-group-item {
      background-color: #1f1f1f;
      color: #ffffff;
      border-color: #333;
    }
  </style>
</head>
<body id="body">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-light">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">CoursePlanner</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0" id="mainNavLinks">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/index.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student/dashboard.jsp">Dashboard</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student/courses.jsp">Courses</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student/timetable.jsp">Timetable</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student/progress.jsp">Progress</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/student/calendar.jsp">Calendar</a></li>
      </ul>

      <div class="d-flex align-items-center">
        <button id="darkToggle" class="btn btn-outline-secondary btn-sm me-2">Dark</button>
        <div class="dropdown">
          <a class="btn btn-outline-primary btn-sm dropdown-toggle" id="profileMenu" role="button" data-bs-toggle="dropdown">Account</a>
          <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="profileMenu">
            <li><a class="dropdown-item" id="navProfile" href="#">Profile</a></li>
            <li>
              <a class="dropdown-item" id="navNotifications" href="${pageContext.request.contextPath}/student/dashboard.jsp#notifications">
                Notifications <span id="notifBadge" class="badge bg-danger ms-2" style="display:none">0</span>
              </a>
            </li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item" id="navLogout" href="#">Logout</a></li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</nav>

<div class="container mt-4" id="mainContainer">
  <h3>Notifications</h3>
  <ul class="list-group">
    <c:if test="${not empty notifications}">
      <c:forEach var="n" items="${notifications}">
        <li class="list-group-item d-flex justify-content-between align-items-center">
          ${n.message}
          <span class="badge bg-secondary date" data-date="${n.createdAt}"></span>
        </li>
      </c:forEach>
    </c:if>
    <c:if test="${empty notifications}">
      <li class="list-group-item text-muted">No notifications available</li>
    </c:if>
  </ul>
</div>

<!-- Dark Mode Script + Date Formatting -->
<script>
  document.addEventListener('DOMContentLoaded', function() {
    // Date formatting
    document.querySelectorAll('.date').forEach(el => {
      const raw = el.dataset.date;
      if (raw) {
        try {
          const date = new Date(raw);
          el.textContent = date.toLocaleDateString() + ' ' + date.toLocaleTimeString();
        } catch (e) {
          el.textContent = raw;
        }
      }
    });

    // Dark mode toggle
    const darkToggle = document.getElementById('darkToggle');
    if (localStorage.getItem('darkMode') === 'true') {
      document.body.classList.add('dark-mode');
    }
    darkToggle.addEventListener('click', () => {
      document.body.classList.toggle('dark-mode');
      localStorage.setItem('darkMode', document.body.classList.contains('dark-mode'));
    });
  });
</script>

</body>
</html>
