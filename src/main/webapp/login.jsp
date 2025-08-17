<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>


<div class="row justify-content-center">
  <div class="col-md-6">
    <h3>Student Login</h3>
    <form id="loginForm" class="card p-3">
      <div class="mb-3">
        <label class="form-label">Username</label>
        <input id="username" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Password</label>
        <input id="password" type="password" class="form-control" required />
      </div>
      <div id="loginError" class="text-danger mb-2" style="display:none"></div>
      <button class="btn btn-primary">Login</button>
      <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-link">Register</a>
    </form>
  </div>
</div>
<script>
document.addEventListener('DOMContentLoaded', () => {
  const form = document.getElementById('loginForm');
  form.addEventListener('submit', async e => {
    e.preventDefault();
    document.getElementById('loginError').style.display = 'none';
    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value;
    
    try {
      const res = await apiFetch('/api/auth/login', {
        method: 'POST',
        body: JSON.stringify({ username, password })
      }, { allow401: true }); // allow to get handled manually

      // expected response: { token: "...", role: "STUDENT", user: { id, name } }
      localStorage.setItem('token', res.token);
      localStorage.setItem('role', res.role);
      localStorage.setItem('user', JSON.stringify(res.user || {}));

      if (res.role === 'ADMIN') location.href = '${pageContext.request.contextPath}/admin/dashboard.jsp';
      else if (res.role === 'FACULTY') location.href = '${pageContext.request.contextPath}/faculty/dashboard.jsp';
      else location.href = '${pageContext.request.contextPath}/student/dashboard.jsp';

    } catch (err) {
      console.error(err);
      document.getElementById('loginError').innerText = (err && err.message) ? err.message : 'Login failed';
      document.getElementById('loginError').style.display = 'block';
    }
  });
});
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
