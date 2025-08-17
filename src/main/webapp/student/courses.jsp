<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<h3>Available Courses</h3>

<div class="mb-3 d-flex">
  <input id="courseSearch" class="form-control me-2" placeholder="Search by code or title" />
  <button id="btnSearch" class="btn btn-outline-primary">Search</button>
</div>

<div id="courses" class="row"></div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  loadCourses();

  document.getElementById('btnSearch').addEventListener('click', loadCourses);
  document.getElementById('courseSearch').addEventListener('keyup', e => {
    if (e.key === 'Enter') loadCourses();
  });
});

async function loadCourses(){
  try {
    const q = document.getElementById('courseSearch').value.trim();
    // Escape $ so JSP doesn't parse it
    const url = q ? `/api/courses?q=\${encodeURIComponent(q)}` : '/api/courses';

    const courses = await apiFetch(eval('`' + url + '`')); // turn it back into JS template literal
    const container = document.getElementById('courses');
    container.innerHTML = '';

    (courses || []).forEach(c => {
      const card = document.createElement('div');
      card.className = 'col-md-4 mb-3';
      card.innerHTML = `
        <div class="card h-100">
          <div class="card-body">
            <h5 class="card-title">\${c.code || ''} - \${c.title || ''}</h5>
            <p class="card-text">\${c.description || ''}</p>
            <p class="small text-muted">Credits: \${c.credits || '-'}</p>
            <button class="btn btn-success btn-sm" onclick="registerCourse('\${c.id}')">Register</button>
            <button class="btn btn-outline-secondary btn-sm" onclick="viewDetails('\${c.id}')">Details</button>
          </div>
        </div>`;
      container.appendChild(card);
    });
  } catch (err) {
    console.error('loadCourses', err);
  }
}

async function registerCourse(id){
  if (!confirm('Register for this course?')) return;
  try {
    await apiFetch(`/api/courses/${id}/register`, { method: 'POST' });
    alert('Registered successfully');
    loadCourses();
  } catch (err) {
    alert('Error: ' + (err?.message || 'Registration failed'));
  }
}

function viewDetails(id){
  const basePath = window.location.pathname.split('/').slice(0, -1).join('/');
  window.location.href = `${window.location.origin}${basePath}/student/courses.jsp#course=${id}`;
}
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
