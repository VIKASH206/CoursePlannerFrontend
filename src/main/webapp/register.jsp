<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<div class="row justify-content-center">
  <div class="col-md-7">
    <h3>Register</h3>
    <form id="registerForm" class="card p-3">
      <div class="mb-3">
        <label class="form-label">Full Name</label>
        <input id="fullName" name="fullName" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Username</label>
        <input id="username" name="username" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Email</label>
        <input id="email" name="email" type="email" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Password</label>
        <input id="password" name="password" type="password" class="form-control" required />
      </div>
      <div class="mb-3">
        <label class="form-label">Role</label>
        <select id="role" name="role" class="form-select">
          <option value="STUDENT">Student</option>
          <option value="FACULTY">Faculty</option>
        </select>
      </div>
      <div id="regMsg" style="display:none"></div>
      <button type="submit" class="btn btn-primary">Register</button>
      <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-link">Back to Login</a>
    </form>
  </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  document.getElementById('registerForm').addEventListener('submit', async e => {
    e.preventDefault();
    const payload = {
      fullName: document.getElementById('fullName').value.trim(),
      username: document.getElementById('username').value.trim(),
      email: document.getElementById('email').value.trim(),
      password: document.getElementById('password').value,
      role: document.getElementById('role').value
    };
    try {
      await apiFetch('/api/auth/register', { 
        method: 'POST', 
        body: JSON.stringify(payload) 
      });
      const msg = document.getElementById('regMsg');
      msg.innerHTML = `<div class="alert alert-success">
        Registered successfully. <a href="${pageContext.request.contextPath}/login.jsp">Login</a>
      </div>`;
      msg.style.display = 'block';
      document.getElementById('registerForm').reset();
    } catch (err) {
      const msg = document.getElementById('regMsg');
      msg.innerHTML = '<div class="alert alert-danger">Error: ' 
        + (err?.message || 'Registration failed') + '</div>';
      msg.style.display = 'block';
    }
  });
});
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
