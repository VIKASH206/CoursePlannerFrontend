// student.js - helper functions for student-facing pages

/**
 * Load the list of registered courses for the logged-in student
 * and render them into the given container <ul> or <div>.
 */
async function loadRegisteredCoursesSimple(containerId) {
  try {
    // This calls backend endpoint to get registered courses
    const list = await apiFetch('/api/courses/registered');
    const el = document.getElementById(containerId);
    if (!el) return;

    el.innerHTML = '';
    (list || []).forEach(c => {
      const li = document.createElement('li');
      li.className = 'list-group-item';
      li.innerText = `${c.code || ''} - ${c.title || ''}`;
      el.appendChild(li);
    });
  } catch (err) {
    console.error('Failed to load registered courses:', err);
    const el = document.getElementById(containerId);
    if (el) el.innerHTML = `<li class="list-group-item text-danger">Error loading courses</li>`;
  }
}

/**
 * Load and render the student's timetable
 */
async function loadMyTimetable(tableBodyId) {
  try {
    const tt = await apiFetch('/api/timetable/my');
    const tbody = document.getElementById(tableBodyId);
    if (!tbody) return;
    tbody.innerHTML = '';

    (tt.times || []).forEach(time => {
      const row = document.createElement('tr');
      let html = `<th>${time}</th>`;
      ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'].forEach(day => {
        html += `<td>${(tt.slots?.[time]?.[day]) || ''}</td>`;
      });
      row.innerHTML = html;
      tbody.appendChild(row);
    });
  } catch (err) {
    console.error('Failed to load timetable:', err);
  }
}

/**
 * Load and render student's degree progress
 */
async function loadDegreeProgress(containerId) {
  try {
    const progress = await apiFetch('/api/progress');
    const container = document.getElementById(containerId);
    if (!container) return;

    container.innerHTML = `
      <div class="mb-3">Credits: ${progress.earned || 0} / ${progress.totalCredits || 0}</div>
      <div class="progress mb-4" style="height:20px;">
        <div class="progress-bar" role="progressbar" style="width:${((progress.earned / progress.totalCredits) || 0) * 100}%">
          ${Math.round(((progress.earned / progress.totalCredits) || 0) * 100)}%
        </div>
      </div>
    `;

    (progress.categories || []).forEach(cat => {
      const card = document.createElement('div');
      card.className = 'card p-3 mb-3';
      card.innerHTML = `
        <h5>${cat.name}</h5>
        <div>${cat.earned} / ${cat.required} credits</div>
        <div class="progress mt-2" style="height:14px;">
          <div class="progress-bar" style="width:${(cat.earned / cat.required) * 100}%"></div>
        </div>
      `;
      container.appendChild(card);
    });
  } catch (err) {
    console.error('Failed to load degree progress:', err);
  }
}

/**
 * Submit course registration
 */
async function registerSelectedCourses(checkboxSelector) {
  const selected = Array.from(document.querySelectorAll(checkboxSelector))
    .filter(cb => cb.checked)
    .map(cb => cb.value);

  if (selected.length === 0) {
    alert('Select at least one course.');
    return;
  }

  try {
    const res = await apiFetch('/api/registration/register', {
      method: 'POST',
      body: { courses: selected }
    });
    if (res.success) {
      alert('Courses registered successfully!');
      location.reload();
    } else {
      alert(res.message || 'Registration failed.');
    }
  } catch (err) {
    console.error('Registration error:', err);
    alert('Error registering courses.');
  }
}
