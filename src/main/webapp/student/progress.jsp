<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<h3>Degree Progress</h3>

<div class="row">
  <div class="col-md-6">
    <h6>Credits Completion</h6>
    <canvas id="creditsChart" width="400" height="400"></canvas>
  </div>
  <div class="col-md-6">
    <h6>Completed Courses</h6>
    <ul id="completedList" class="list-group"></ul>
  </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  loadProgress();
});

async function loadProgress(){
  try {
    const data = await apiFetch('/api/degree-progress'); // expected { completedCredits, totalCredits, coursesCompleted[] }
    const completed = data.completedCredits || 0;
    const total = data.totalCredits || 1;
    const remaining = Math.max(0, total - completed);
    // Chart.js donut
    const ctx = document.getElementById('creditsChart');
    new Chart(ctx, {
      type: 'doughnut',
      data: {
        labels: ['Completed','Remaining'],
        datasets: [{ data: [completed, remaining] }]
      },
      options: { responsive: true }
    });
    // Completed list
    const list = document.getElementById('completedList');
    list.innerHTML = '';
    (data.coursesCompleted || []).forEach(c => {
      const li = document.createElement('li'); li.className='list-group-item';
      li.innerText = `${c.code || ''} - ${c.title || ''}`;
      list.appendChild(li);
    });
  } catch (err) {
    console.error(err);
  }
}
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
