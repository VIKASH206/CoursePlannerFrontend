// common.js - loaded in header.jsp
const API_BASE = 'http://localhost:8088'; // backend port from Spring Boot

async function apiFetch(path, opts = {}, extra = {}) {
  // extra.allow401 : allow caller handle 401 instead of auto-redirect
  const url = (path.startsWith('http') ? path : API_BASE + path);
  opts.headers = opts.headers || {};
  opts.headers['Content-Type'] = opts.headers['Content-Type'] || 'application/json';

  // Add userId from localStorage (used by backend for auth if needed)
  const userId = localStorage.getItem('userId');
  if (userId) {
    opts.headers['X-User-Id'] = userId;
  }

  if (!opts.method) opts.method = 'GET';
  if (opts.body && typeof opts.body !== 'string') {
    opts.body = JSON.stringify(opts.body);
  }

  const res = await fetch(url, opts);

  if (res.status === 401 && !extra.allow401) {
    alert('Session expired. Redirecting to login.');
    logout();
    throw { message: 'Unauthorized' };
  }

  if (!res.ok) {
    let errText;
    try { errText = await res.json(); } catch (e) { errText = await res.text(); }
    const message = (errText && errText.message)
      ? errText.message
      : (typeof errText === 'string' ? errText : 'Error');
    throw { status: res.status, message: message };
  }

  if (res.status === 204) return null; // empty
  try { return await res.json(); } catch (e) { return null; }
}

/* dark mode toggle and setup */
(function(){
  document.addEventListener('DOMContentLoaded', () => {
    const body = document.getElementById('body');
    const toggle = document.getElementById('darkToggle');
    if (!body || !toggle) return;
    const mode = localStorage.getItem('darkMode') === 'true';
    if (mode) body.classList.add('dark');
    toggle.addEventListener('click', () => {
      const now = body.classList.toggle('dark');
      localStorage.setItem('darkMode', now ? 'true' : 'false');
    });
  });
})();

/* auth helpers */
function authGuard(){
  const userId = localStorage.getItem('userId');
  if(!userId){
    window.location.href = ${location.origin}${location.pathname.replace(/[^/]*$/, '')}login.jsp;
    throw new Error('Unauthorized');
  }
}

function logout(){
  localStorage.removeItem('userId');
  localStorage.removeItem('role');
  localStorage.removeItem('user');
  window.location.href = ${location.origin}${location.pathname.replace(/[^/]*$/, '')}login.jsp;
}

/* Load current logged-in user from backend */
async function loadCurrentUser() {
  try {
    const user = await apiFetch('/user/me'); // backend API call
    console.log("Current user:", user);

    // Save in localStorage for reuse
    localStorage.setItem('user', JSON.stringify(user));
    localStorage.setItem('userId', user.id || user.email || '');
    localStorage.setItem('role', user.role || '');

    // Update UI if element exists
    const userInfo = document.getElementById('userInfo');
    if (userInfo) {
      userInfo.innerText = Logged in as: ${user.fullName || user.email || 'Unknown'};
    }

    // Update nav profile if available
    const navProfile = document.getElementById('navProfile');
    if (navProfile) {
      navProfile.innerText = user.fullName || user.name || user.email || 'Account';
      navProfile.href = ${location.origin}${location.pathname.replace(/[^/]*$/, '')}student/dashboard.jsp;
    }

  } catch (err) {
    console.error("Error loading current user:", err);
    if (err.status === 401) {
      logout();
    }
  }
}

/* Navigation setup */
document.addEventListener('DOMContentLoaded', () => {
  const user = JSON.parse(localStorage.getItem('user') || '{}');
  const name = user.fullName || user.name || localStorage.getItem('role') || 'Account';
  const navProfile = document.getElementById('navProfile');
  if(navProfile) {
    navProfile.innerText = name;
    navProfile.href = ${location.origin}${location.pathname.replace(/[^/]*$/, '')}student/dashboard.jsp;
  }

  document.getElementById('navLogout')?.addEventListener('click', (e) => {
    e.preventDefault();
    logout();
  });

  updateNotifBadge();
  setInterval(updateNotifBadge, 30000);
});

/* Notification badge updater */
async function updateNotifBadge(){
  try {
    const notifs = await apiFetch('/api/notifications');
    const b = document.getElementById('notifBadge');
    if(notifs && notifs.length){
      b.style.display = 'inline-block';
      b.innerText = notifs.length;
    } else b.style.display = 'none';
  } catch (err) {
    // ignore errors silently
  }
}   