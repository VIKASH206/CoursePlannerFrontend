<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<h3>Course Feedback</h3>
<div class="card p-3">
  <div class="mb-3">
    <label class="form-label">Course</label>
    <select id="feedbackCourse" class="form-select"></select>
  </div>
  <div class="mb-3">
    <label class="form-label">Rating (1-5)</label>
    <input id="rating" type="number" min="1" max="5" class="form-control" value="5" />
  </div>
  <div class="mb-3">
    <label class="form-label">Comment</label>
    <textarea id="comment" class="form-control"></textarea>
  </div>
  <button id="submitFeedback" class="btn btn-primary">Submit</button>
  <div id="feedbackResult" class="mt-3"></div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  loadRegisteredCourses();
  document.getElementById('submitFeedback').addEventListener('click', submitFeedback);
});

async function loadRegisteredCourses(){
  try {
    const courses = await apiFetch('/api/courses/registered');
    const sel = document.getElementById('feedbackCourse');
    sel.innerHTML = '';
    (courses || []).forEach(c => {
      const opt = document.createElement('option'); opt.value=c.id; opt.text = `${c.code || ''} - ${c.title}`;
      sel.appendChild(opt);
    });
  } catch (err) { console.error(err); }
}

async function submitFeedback(){
  try {
    const id = document.getElementById('feedbackCourse').value;
    const payload = { rating: parseInt(document.getElementById('rating').value,10), comment: document.getElementById('comment').value.trim() };
    const res = await apiFetch(`/api/courses/${id}/feedback`, { method: 'POST', body: JSON.stringify(payload) });
    // backend may return sentiment or success
    document.getElementById('feedbackResult').innerHTML = '<div class="alert alert-success">Feedback submitted</div>';
  } catch (err) {
    document.getElementById('feedbackResult').innerHTML = '<div class="alert alert-danger">Error submitting feedback</div>';
    console.error(err);
  }
}
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
