<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<main class="container-fluid">
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h2 class="mb-0">Student Dashboard</h2>
    <div class="dropdown">
      <button class="btn btn-outline-secondary dropdown-toggle" type="button" id="dashboardActions" data-bs-toggle="dropdown">
        <i class="fas fa-cog me-1"></i> Actions
      </button>
      <ul class="dropdown-menu dropdown-menu-end">
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/student/courses.jsp"><i class="fas fa-book me-2"></i>Register Courses</a></li>
        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/student/timetable.jsp"><i class="fas fa-calendar-alt me-2"></i>View Full Timetable</a></li>
        <li><hr class="dropdown-divider"></li>
        <li><a class="dropdown-item" href="#" id="refreshDashboard"><i class="fas fa-sync-alt me-2"></i>Refresh Data</a></li>
      </ul>
    </div>
  </div>

  <!-- Stats Cards -->
  <div class="row g-4 mb-4">
    <div class="col-md-6 col-lg-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <h6 class="card-subtitle text-muted">Welcome</h6>
              <h3 id="userName" class="card-title mb-1">—</h3>
              <span id="userRole" class="badge bg-primary"></span>
            </div>
            <div class="avatar bg-primary bg-opacity-10 p-3 rounded-circle">
              <i class="fas fa-user-graduate text-primary fs-4"></i>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-md-6 col-lg-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <h6 class="card-subtitle text-muted">Registered Courses</h6>
              <h3 id="registeredCount" class="card-title mb-2">0</h3>
              <a href="${pageContext.request.contextPath}/student/courses.jsp" class="btn btn-sm btn-outline-primary">Manage Courses</a>
            </div>
            <div class="avatar bg-info bg-opacity-10 p-3 rounded-circle">
              <i class="fas fa-book text-info fs-4"></i>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-md-6 col-lg-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <h6 class="card-subtitle text-muted">Upcoming Class</h6>
              <h5 id="upcomingClass" class="card-title mb-1">—</h5>
              <small id="upcomingTime" class="text-muted"></small>
            </div>
            <div class="avatar bg-warning bg-opacity-10 p-3 rounded-circle">
              <i class="fas fa-clock text-warning fs-4"></i>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-md-6 col-lg-3">
      <div class="card shadow-sm h-100">
        <div class="card-body">
          <div class="d-flex justify-content-between align-items-center">
            <div>
              <h6 class="card-subtitle text-muted">Degree Progress</h6>
              <div class="progress mb-2" style="height: 8px;">
                <div id="progressBar" class="progress-bar progress-bar-striped" role="progressbar" style="width: 0%"></div>
              </div>
              <h5 id="progressText" class="card-title">0% Complete</h5>
            </div>
            <div class="avatar bg-success bg-opacity-10 p-3 rounded-circle">
              <i class="fas fa-chart-line text-success fs-4"></i>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Main Content -->
  <div class="row g-4">
    <div class="col-lg-8">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-white">
          <div class="d-flex justify-content-between align-items-center">
            <h5 class="mb-0">Weekly Schedule</h5>
            <div>
              <button class="btn btn-sm btn-outline-secondary" id="prevWeek"><i class="fas fa-chevron-left"></i></button>
              <span class="mx-2" id="weekRange">This Week</span>
              <button class="btn btn-sm btn-outline-secondary" id="nextWeek"><i class="fas fa-chevron-right"></i></button>
            </div>
          </div>
        </div>
        <div class="card-body">
          <div id="miniTimetable" class="table-responsive">
            <div class="text-center py-5">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="col-lg-4">
      <div class="card shadow-sm h-100">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
          <h5 class="mb-0">Notifications</h5>
          <button class="btn btn-sm btn-outline-secondary" id="markAllRead">
            <i class="fas fa-check-double"></i> Mark All Read
          </button>
        </div>
        <div class="card-body p-0">
          <div id="notifList" class="list-group list-group-flush">
            <div class="text-center py-5">
              <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
              </div>
            </div>
          </div>
        </div>
        <div class="card-footer bg-white text-center">
          <a href="#" class="text-decoration-none">View All Notifications</a>
        </div>
      </div>
    </div>
  </div>
</main>

<script>
document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  
  loadDashboard();
  
  document.getElementById('refreshDashboard').addEventListener('click', (e) => {
    e.preventDefault();
    loadDashboard();
  });
  
  document.getElementById('markAllRead').addEventListener('click', async () => {
    try {
      await apiFetch('/api/notifications/mark-read', { method: 'POST' });
      loadDashboard();
    } catch (err) {
      console.error('Error marking notifications as read', err);
    }
  });
});

async function loadDashboard() {
  try {
    document.getElementById('miniTimetable').innerHTML = 
      '<div class="text-center py-5">' +
      '  <div class="spinner-border text-primary" role="status">' +
      '    <span class="visually-hidden">Loading...</span>' +
      '  </div>' +
      '</div>';
    
    document.getElementById('notifList').innerHTML = 
      '<div class="text-center py-5">' +
      '  <div class="spinner-border text-primary" role="status">' +
      '    <span class="visually-hidden">Loading...</span>' +
      '  </div>' +
      '</div>';
    
    const user = JSON.parse(localStorage.getItem('user') || '{}');
    document.getElementById('userName').innerText = user.fullName || user.name || 'Student';
    document.getElementById('userRole').innerText = localStorage.getItem('role') || '';
    
    const registered = await apiFetch('/api/courses/registered');
    document.getElementById('registeredCount').innerText = registered.length || 0;
    
    const timetable = await apiFetch('/api/timetable/upcoming');
    if (timetable && timetable.length > 0) {
      const nextClass = timetable[0];
      document.getElementById('upcomingClass').innerText = nextClass.course;
      document.getElementById('upcomingTime').innerText = nextClass.day + ' at ' + nextClass.start;
    } else {
      document.getElementById('upcomingClass').innerText = 'No upcoming classes';
      document.getElementById('upcomingTime').innerText = '';
    }
    
    renderTimetable(timetable || []);
    
    const progress = await apiFetch('/api/degree-progress');
    const percent = Math.round((progress.completedCredits / (progress.totalCredits || 1)) * 100);
    document.getElementById('progressBar').style.width = percent + '%';
    document.getElementById('progressText').innerText = percent + '% Complete';
    
    const notifs = await apiFetch('/api/notifications');
    renderNotifications(notifs || []);
    
  } catch (err) {
    console.error('Dashboard error', err);
    document.getElementById('miniTimetable').innerHTML = 
      '<div class="alert alert-danger">Error loading timetable</div>';
    document.getElementById('notifList').innerHTML = 
      '<div class="alert alert-danger">Error loading notifications</div>';
  }
}

function renderTimetable(classes) {
  const timetableEl = document.getElementById('miniTimetable');
  
  if (classes.length === 0) {
    timetableEl.innerHTML = 
      '<div class="alert alert-info">' +
      '  No classes scheduled for this week' +
      '</div>';
    return;
  }
  
  const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
  const grouped = {};
  days.forEach(day => grouped[day] = []);
  
  classes.forEach(cls => {
    if (grouped[cls.day]) {
      grouped[cls.day].push(cls);
    }
  });
  
  days.forEach(day => {
    grouped[day].sort((a, b) => a.start.localeCompare(b.start));
  });
  
  let html = '<table class="table table-hover table-sm">' +
             '<thead>' +
             '  <tr>' +
             '    <th>Day</th>' +
             '    <th>Time</th>' +
             '    <th>Course</th>' +
             '    <th>Location</th>' +
             '  </tr>' +
             '</thead>' +
             '<tbody>';
  
  days.forEach(day => {
    if (grouped[day].length > 0) {
      grouped[day].forEach((cls, idx) => {
        html += '<tr>';
        if (idx === 0) {
          html += '<td rowspan="' + grouped[day].length + '">' + day + '</td>';
        }
        html += '<td>' + cls.start + ' - ' + cls.end + '</td>' +
                '<td>' + cls.course + '</td>' +
                '<td>' + (cls.location || '—') + '</td>' +
                '</tr>';
      });
    }
  });
  
  html += '</tbody></table>';
  timetableEl.innerHTML = html;
}

function renderNotifications(notifs) {
  const notifList = document.getElementById('notifList');
  
  if (notifs.length === 0) {
    notifList.innerHTML = 
      '<div class="alert alert-info m-3">' +
      '  No new notifications' +
      '</div>';
    return;
  }
  
  notifList.innerHTML = '';
  
  notifs.forEach(n => {
    const li = document.createElement('div');
    li.className = 'list-group-item list-group-item-action' + (n.unread ? ' list-group-item-primary' : '');
    li.innerHTML = 
      '<div class="d-flex w-100 justify-content-between">' +
      '  <h6 class="mb-1">' + (n.title || 'Notification') + '</h6>' +
      '  <small class="text-muted">' + new Date(n.createdAt).toLocaleTimeString() + '</small>' +
      '</div>' +
      '<p class="mb-1">' + n.message + '</p>' +
      '<small class="text-muted">' + new Date(n.createdAt).toLocaleDateString() + '</small>';
    
    if (n.link) {
      li.addEventListener('click', () => {
        window.location.href = n.link;
      });
    }
    
    notifList.appendChild(li);
  });
}
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>   