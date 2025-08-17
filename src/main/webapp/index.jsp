<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<!-- Hero Section -->
<section class="hero-section bg-gradient-primary text-white position-relative gap-2 mt-2">
  <div class="container py-6 py-lg-8">
    <div class="row justify-content-center">
      <div class="col-lg-8 text-center">
        <h1 class="display-8 fw-bold mb-2">
          <span class="d-block">Smart Course</span>
          <span class="d-block">Planning</span>
        </h1>
        <p class="lead mb-5 fs-4">
          Intelligent scheduling, personalized recommendations,<br>
          and seamless degree tracking - all in one platform
        </p>
        <div class="d-flex justify-content-center gap-4 mt-4">
          <a href="login.jsp" class="btn btn-light btn-lg px-4 rounded-pill fw-semibold">Get Started</a>
          <a href="register.jsp" class="btn btn-outline-light btn-lg px-4 rounded-pill fw-semibold">Create Account</a>
        </div>
      </div>
    </div>
  </div>
  
  <!-- Wave Divider -->
  <div class="position-absolute bottom-0 start-0 w-100 overflow-hidden" style="line-height: 0;">
    <svg class="w-100" style="height: 40px;" viewBox="0 0 1100 110" preserveAspectRatio="none">
      <path d="M0,0V46.29c47.79,22.2,103.59,32.17,158,28,70.36-5.37,136.33-33.31,206.8-37.5C438.64,32.43,512.34,53.67,583,72.05c69.27,18,138.3,24.88,209.4,13.08,36.15-6,69.85-17.84,104.45-29.34C989.49,25,1113-14.29,1200,52.47V0Z" opacity=".25" fill="white"></path>
      <path d="M0,0V15.81C13,36.92,27.64,56.86,47.69,72.05,99.41,111.27,165,111,224.58,91.58c31.15-10.15,60.09-26.07,89.67-39.8,40.92-19,84.73-46,130.83-49.67,36.26-2.85,70.9,9.42,98.6,31.56,31.77,25.39,62.32,62,103.63,73,40.44,10.79,81.35-6.69,119.13-24.28s75.16-39,116.92-43.05c59.73-5.85,113.28,22.88,168.9,38.84,30.2,8.66,59,6.17,87.09-7.5,22.43-10.89,48-26.93,60.65-49.24V0Z" opacity=".5" fill="white"></path>
      <path d="M0,0V5.63C149.93,59,314.09,71.32,475.83,42.57c43-7.64,84.23-20.12,127.61-26.46,59-8.63,112.48,12.24,165.56,35.4C827.93,77.22,886,95.24,951.2,90c86.53-7,172.46-45.71,248.8-84.81V0Z" fill="white"></path>
    </svg>
  </div>
</section>

<!-- Main Content -->
<div class="container mt-5">
  <div class="row g-4 mb-5">
    <!-- Quick Links -->
    <div class="col-md-6">
      <div class="card border-0 h-100 shadow-lg hover-shadow-lg transition-all">
        <div class="card-body p-4 p-lg-5">
          <div class="d-flex align-items-center mb-4">
            <div class="bg-primary bg-opacity-10 p-3 rounded-circle me-3">
              <i class="bi bi-link-45deg fs-3 text-primary"></i>
            </div>
            <h3 class="card-title fw-bold mb-0">Quick Access</h3>
          </div>
          <div class="d-grid gap-3">
            <a href="student/courses.jsp" class="d-flex align-items-center p-3 rounded-3 bg-light text-decoration-none text-dark hover-bg-primary hover-text-white transition-all">
              <i class="bi bi-book me-3 fs-5"></i>
              <span class="fs-5 fw-medium">Browse Courses</span>
            </a>
            <a href="student/timetable.jsp" class="d-flex align-items-center p-3 rounded-3 bg-light text-decoration-none text-dark hover-bg-primary hover-text-white transition-all">
              <i class="bi bi-calendar-week me-3 fs-5"></i>
              <span class="fs-5 fw-medium">View Timetable</span>
            </a>
            <a href="student/progress.jsp" class="d-flex align-items-center p-3 rounded-3 bg-light text-decoration-none text-dark hover-bg-primary hover-text-white transition-all">
              <i class="bi bi-graph-up me-3 fs-5"></i>
              <span class="fs-5 fw-medium">Degree Progress</span>
            </a>
          </div>
        </div>
      </div>
    </div>

    <!-- Project Features -->
    <div class="col-md-6">
      <div class="card border-0 h-100 shadow-lg hover-shadow-lg transition-all">
        <div class="card-body p-4 p-lg-5">
          <div class="d-flex align-items-center mb-4">
            <div class="bg-primary bg-opacity-10 p-3 rounded-circle me-3">
              <i class="bi bi-stars fs-3 text-primary"></i>
            </div>
            <h3 class="card-title fw-bold mb-0">Key Features</h3>
          </div>
          <ul class="list-unstyled d-grid gap-3">
            <li class="d-flex align-items-start">
              <i class="bi bi-person-check text-primary me-3 mt-1"></i>
              <span class="fs-5">Role-based access (Student/Faculty/Admin)</span>
            </li>
            <li class="d-flex align-items-start">
              <i class="bi bi-chat-square-text text-primary me-3 mt-1"></i>
              <span class="fs-5">Course registration & feedback system</span>
            </li>
            <li class="d-flex align-items-start">
              <i class="bi bi-calendar-event text-primary me-3 mt-1"></i>
              <span class="fs-5">Smart timetable & calendar sync</span>
            </li>
            <li class="d-flex align-items-start">
              <i class="bi bi-robot text-primary me-3 mt-1"></i>
              <span class="fs-5">AI-powered recommendations</span>
            </li>
          </ul>
        </div>
      </div>
    </div>
  </div>

  <!-- Additional Modern Section -->
  <div class="row g-4 mb-5">
    <div class="col-12">
      <div class="card border-0 shadow-lg">
        <div class="card-body p-5 text-center">
          <h2 class="fw-bold mb-4">Experience the Future of Academic Planning</h2>
          <p class="lead mb-4">Our platform uses advanced algorithms to optimize your academic journey.</p>
          <div class="row g-4 mt-4">
            <div class="col-md-4">
              <div class="p-4">
                <div class="bg-primary bg-opacity-10 p-3 rounded-circle d-inline-block mb-3">
                  <i class="bi bi-lightning-charge fs-2 text-primary"></i>
                </div>
                <h4 class="fw-bold">Fast Scheduling</h4>
                <p>Generate conflict-free timetables in seconds</p>
              </div>
            </div>
            <div class="col-md-4">
              <div class="p-4">
                <div class="bg-primary bg-opacity-10 p-3 rounded-circle d-inline-block mb-3">
                  <i class="bi bi-bar-chart fs-2 text-primary"></i>
                </div>
                <h4 class="fw-bold">Progress Insights</h4>
                <p>Visualize your degree completion status</p>
              </div>
            </div>
            <div class="col-md-4">
              <div class="p-4">
                <div class="bg-primary bg-opacity-10 p-3 rounded-circle d-inline-block mb-3">
                  <i class="bi bi-shield-check fs-2 text-primary"></i>
                </div>
                <h4 class="fw-bold">Smart Alerts</h4>
                <p>Get notifications for important deadlines</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>