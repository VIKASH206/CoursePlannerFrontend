<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<main class="container-fluid">
  <div class="d-flex justify-content-between align-items-center mb-4">
    <div>
      <h2 class="mb-1">Weekly Timetable</h2>
      <p class="text-muted mb-0" id="weekRange">Current Week</p>
    </div>
    <div>
      <button class="btn btn-outline-secondary me-2" id="prevWeek">
        <i class="fas fa-chevron-left"></i>
      </button>
      <button class="btn btn-outline-secondary me-2" id="todayWeek">
        Today
      </button>
      <button class="btn btn-outline-secondary" id="nextWeek">
        <i class="fas fa-chevron-right"></i>
      </button>
    </div>
  </div>

  <div class="card shadow-sm mb-4">
    <div class="card-body p-0">
      <div id="loadingIndicator" class="text-center py-5">
        <div class="spinner-border text-primary" role="status">
          <span class="visually-hidden">Loading...</span>
        </div>
        <p class="mt-2">Loading timetable...</p>
      </div>

      <div id="timetableContainer" style="display: none;">
        <!-- Timetable will be rendered here -->
      </div>

      <div id="noClasses" class="text-center py-5" style="display: none;">
        <i class="fas fa-calendar-times fa-3x text-muted mb-3"></i>
        <h4>No Classes Scheduled</h4>
        <p class="text-muted">You have no classes scheduled for this week</p>
      </div>
    </div>
  </div>

  <!-- Class Details Modal -->
  <div class="modal fade" id="classDetailsModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="classModalTitle">Class Details</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body" id="classModalBody">
          Loading class information...
        </div>
        <div class="modal-footer">
          <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
          <button type="button" class="btn btn-primary" id="viewCourseBtn">
            <i class="fas fa-book me-1"></i> View Course
          </button>
        </div>
      </div>
    </div>
  </div>
</main>

<script>
// Current week tracking
let currentWeek = 0; // 0 = current week, -1 = previous week, etc.
let selectedClassId = null;

document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  setupEventListeners();
  loadTimetable();
});

function setupEventListeners() {
  // Week navigation
  document.getElementById('prevWeek').addEventListener('click', () => {
    currentWeek--;
    loadTimetable();
  });
  
  document.getElementById('nextWeek').addEventListener('click', () => {
    currentWeek++;
    loadTimetable();
  });
  
  document.getElementById('todayWeek').addEventListener('click', () => {
    currentWeek = 0;
    loadTimetable();
  });
  
  // Modal view course button
  document.getElementById('viewCourseBtn').addEventListener('click', () => {
    if (selectedClassId) {
      const basePath = window.location.pathname.substring(0, window.location.pathname.lastIndexOf('/') + 1);
      window.location.href = window.location.origin + basePath + 'student/courses.jsp#course=' + selectedClassId;
    }
  });
}

async function loadTimetable() {
  try {
    showLoading(true);
    
    // Update week display
    updateWeekDisplay();
    
    // Load timetable data with week offset
    const data = await apiFetch('/api/timetable?week=' + currentWeek);
    renderTimetable(data || []);
    
  } catch (err) {
    console.error('Failed to load timetable', err);
    showError();
  } finally {
    showLoading(false);
  }
}

function updateWeekDisplay() {
  const now = new Date();
  const currentDate = new Date(now);
  currentDate.setDate(now.getDate() + currentWeek * 7);
  
  const startOfWeek = new Date(currentDate);
  startOfWeek.setDate(currentDate.getDate() - currentDate.getDay() + (currentDate.getDay() === 0 ? -6 : 1));
  
  const endOfWeek = new Date(startOfWeek);
  endOfWeek.setDate(startOfWeek.getDate() + 4); // Mon-Fri
  
  const options = { month: 'short', day: 'numeric' };
  const weekString = currentWeek === 0 
    ? 'Current Week' 
    : startOfWeek.toLocaleDateString(undefined, options) + ' - ' + endOfWeek.toLocaleDateString(undefined, options);
  
  document.getElementById('weekRange').textContent = weekString;
}

function renderTimetable(classes) {
  const container = document.getElementById('timetableContainer');
  
  if (classes.length === 0) {
    container.style.display = 'none';
    document.getElementById('noClasses').style.display = 'block';
    return;
  }
  
  document.getElementById('noClasses').style.display = 'none';
  container.style.display = 'block';
  
  // Build timeslots from 08:00 to 20:00 in 30-minute increments
  const startHour = 8, endHour = 20;
  const days = ['MON', 'TUE', 'WED', 'THU', 'FRI'];
  const dayNames = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'];
  
  let html = '<table class="table table-bordered align-middle"><thead><tr><th style="width: 120px;">Time</th>';
  
  // Add day headers
  days.forEach((d, i) => {
    const today = new Date();
    const dayDiff = currentWeek * 7 + (i - today.getDay() + 1);
    const dayDate = new Date(today);
    dayDate.setDate(today.getDate() + dayDiff);
    
    const isToday = dayDiff === 0;
    const dateStr = dayDate.toLocaleDateString(undefined, { month: 'short', day: 'numeric' });
    
    html += '<th class="' + (isToday ? 'bg-light' : '') + '">' +
      '<div class="d-flex flex-column">' +
        '<span>' + dayNames[i] + '</span>' +
        '<small class="text-muted">' + dateStr + '</small>' +
      '</div>' +
    '</th>';
  });
  
  html += '</tr></thead><tbody>';
  
  // Create time slots
  for (let h = startHour; h < endHour; h++) {
    for (let m = 0; m < 60; m += 30) {
      const timeLabel = (h < 10 ? '0' : '') + h + ':' + (m < 10 ? '0' : '') + m;
      const nextHour = m === 30 ? h + 1 : h;
      const nextMinute = m === 30 ? 0 : 30;
      const nextTimeLabel = (nextHour < 10 ? '0' : '') + nextHour + ':' + (nextMinute < 10 ? '0' : '') + nextMinute;
      
      html += '<tr><td class="text-muted small">' + timeLabel + '-' + nextTimeLabel + '</td>';
      
      // Check each day for classes in this time slot
      days.forEach(d => {
        const cellEntries = classes.filter(e => 
          e.day === d && overlaps(e.startTime, e.endTime, timeLabel)
        );
        
        if (cellEntries.length > 0) {
          const e = cellEntries[0];
          const duration = calculateDuration(e.startTime, e.endTime);
          const rowSpan = Math.max(1, Math.floor(duration / 30));
          
          // Only create cell if not already covered by a rowspan
          if (!e._rendered) {
            html += '<td rowspan="' + rowSpan + '" class="p-0">' +
              '<div class="timetable-class p-2 h-100 ' + 
                (e.type === 'LECTURE' ? 'bg-primary text-white' : 
                 e.type === 'LAB' ? 'bg-success text-white' : 'bg-info text-dark') + '" ' +
                'onclick="showClassDetails(\'' + e.id + '\')" ' +
                'data-bs-toggle="tooltip" data-bs-placement="top" ' +
                'title="Click for details">' +
                '<div class="d-flex flex-column">' +
                  '<strong>' + e.courseCode + '</strong>' +
                  '<small>' + (e.type || 'CLASS') + '</small>' +
                  '<small>' + (e.venue || '') + '</small>' +
                '</div>' +
              '</div>' +
            '</td>';
            e._rendered = true;
          }
        } else {
          html += '<td></td>';
        }
      });
      
      html += '</tr>';
    }
  }
  
  html += '</tbody></table>';
  container.innerHTML = html;
  
  // Initialize tooltips
  const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
  tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl);
  });
}

function calculateDuration(start, end) {
  const [startH, startM] = start.split(':').map(Number);
  const [endH, endM] = end.split(':').map(Number);
  return (endH * 60 + endM) - (startH * 60 + startM);
}

function overlaps(start, end, time) {
  const [timeH, timeM] = time.split(':').map(Number);
  const [startH, startM] = start.split(':').map(Number);
  const [endH, endM] = end.split(':').map(Number);
  
  const timeMinutes = timeH * 60 + timeM;
  const startMinutes = startH * 60 + startM;
  const endMinutes = endH * 60 + endM;
  
  return timeMinutes >= startMinutes && timeMinutes < endMinutes;
}

async function showClassDetails(classId) {
  try {
    selectedClassId = classId;
    const classInfo = await apiFetch('/api/timetable/' + classId);
    
    document.getElementById('classModalTitle').textContent = 
      classInfo.courseCode + ' - ' + (classInfo.courseName || '');
    
    document.getElementById('classModalBody').innerHTML = 
      '<div class="row">' +
        '<div class="col-md-6">' +
          '<p><strong>Type:</strong> ' + (classInfo.type || '—') + '</p>' +
          '<p><strong>Day:</strong> ' + (classInfo.day || '—') + '</p>' +
          '<p><strong>Time:</strong> ' + (classInfo.startTime || '') + ' - ' + (classInfo.endTime || '') + '</p>' +
          '<p><strong>Duration:</strong> ' + calculateDuration(classInfo.startTime, classInfo.endTime) + ' minutes</p>' +
        '</div>' +
        '<div class="col-md-6">' +
          '<p><strong>Venue:</strong> ' + (classInfo.venue || '—') + '</p>' +
          '<p><strong>Instructor:</strong> ' + (classInfo.instructor || '—') + '</p>' +
          '<p><strong>Section:</strong> ' + (classInfo.section || '—') + '</p>' +
        '</div>' +
      '</div>' +
      (classInfo.notes ? '<div class="mt-3"><strong>Notes:</strong><p>' + classInfo.notes + '</p></div>' : '');
    
    // Show modal
    const modal = new bootstrap.Modal(document.getElementById('classDetailsModal'));
    modal.show();
    
  } catch (err) {
    console.error('Failed to load class details', err);
    document.getElementById('classModalBody').innerHTML = 
      '<div class="alert alert-danger">' +
        'Failed to load class details. Please try again.' +
      '</div>';
  }
}

function showLoading(show) {
  document.getElementById('loadingIndicator').style.display = show ? 'block' : 'none';
  document.getElementById('timetableContainer').style.display = show ? 'none' : 'block';
  if (!show) document.getElementById('noClasses').style.display = 'none';
}

function showError() {
  showLoading(false);
  document.getElementById('noClasses').innerHTML = 
    '<i class="fas fa-exclamation-triangle fa-3x text-danger mb-3"></i>' +
    '<h4>Error Loading Timetable</h4>' +
    '<p class="text-muted">Please try again later</p>' +
    '<button onclick="loadTimetable()" class="btn btn-outline-primary">Retry</button>';
  document.getElementById('noClasses').style.display = 'block';
}
</script>

<style>
.timetable-class {
  cursor: pointer;
  transition: all 0.2s;
  border-left: 4px solid rgba(0,0,0,0.1);
}
.timetable-class:hover {
  transform: scale(1.02);
  box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}
</style>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>