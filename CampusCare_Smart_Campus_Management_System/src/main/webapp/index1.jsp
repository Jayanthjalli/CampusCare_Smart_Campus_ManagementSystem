<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>CampusCare | Smart Campus</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body>
<nav class="navbar navbar-expand-lg navbar-dark site-nav">
  <div class="container py-2">
    <a class="navbar-brand" href="index1.jsp">
      <span class="brand-mark">CC</span>CampusCare
      <span class="brand-sub">SMART CAMPUS MANAGEMENT</span>
    </a>
    <div class="navbar-collapse d-block" id="mainNav">
      <div class="navbar-nav ms-auto flex-row flex-wrap justify-content-end align-items-center gap-1">
        <a class="nav-link" href="index1.jsp">Home</a>
        <a class="nav-link" href="courses">Academics</a>
        <a class="nav-link" href="notices">Notices</a>
        <a class="nav-link" href="login.jsp">Student Portal</a>
        <a class="nav-link" href="login.jsp">Faculty Portal</a>
        <a class="btn btn-gold ms-lg-2 px-3" href="login.jsp">Login</a>
        <a class="btn btn-outline-light ms-lg-2 px-3" href="register.jsp">Register</a>
      </div>
    </div>
  </div>
</nav>

<section class="hero">
  <div class="container hero-content">
    <div class="row align-items-center g-5">
      <div class="col-lg-8">
        <span class="eyebrow">Digital campus experience</span>
        <h1>Learn. Connect.<br><span style="color:#f1d28b">Achieve more.</span></h1>
        <p>CampusCare brings students, faculty and administrators together through one secure, simple and professional campus management platform.</p>
        <div class="d-flex flex-wrap gap-3 mt-4">
          <a href="login.jsp" class="btn btn-gold btn-lg px-4">Enter Campus Portal</a>
          <a href="courses" class="btn btn-outline-light btn-lg px-4">Explore Academics</a>
        </div>
      </div>
      <div class="col-lg-4">
        <div class="hero-panel">
          <div class="mini-title">CampusCare at a glance</div>
          <a class="quick-link" href="courses"><span>Academic courses</span><span>→</span></a>
          <a class="quick-link" href="notices"><span>Latest campus notices</span><span>→</span></a>
          <a class="quick-link" href="login.jsp"><span>Student services</span><span>→</span></a>
          <a class="quick-link" href="login.jsp"><span>Faculty services</span><span>→</span></a>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="stat-strip">
  <div class="container">
    <div class="row g-3">
      <div class="col-6 col-lg-3"><div class="stat-card"><div class="stat-number">500+</div><div class="stat-label">Student community</div></div></div>
      <div class="col-6 col-lg-3"><div class="stat-card"><div class="stat-number">50+</div><div class="stat-label">Faculty members</div></div></div>
      <div class="col-6 col-lg-3"><div class="stat-card"><div class="stat-number">30+</div><div class="stat-label">Academic courses</div></div></div>
      <div class="col-6 col-lg-3"><div class="stat-card"><div class="stat-number">24/7</div><div class="stat-label">Digital access</div></div></div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="row align-items-center g-5">
      <div class="col-lg-6">
        <div class="section-head mb-0">
          <div class="kicker">About CampusCare</div>
          <h2 class="section-title">A smarter way to manage campus life.</h2>
          <p class="section-copy">CampusCare is designed as a centralized digital platform for academic and campus services. Students can access their information, attendance, courses, notices, complaints and feedback, while faculty and administrators can manage essential operations.</p>
          <a href="login.jsp" class="btn btn-navy mt-3 px-4">Access your portal →</a>
        </div>
      </div>
      <div class="col-lg-6">
        <div class="info-panel">
          <h5 class="fw-bold mb-3">Built around the campus community</h5>
          <ul class="info-list">
            <li><span class="check">✓</span><span>Centralized student and faculty information</span></li>
            <li><span class="check">✓</span><span>Clear academic and attendance access</span></li>
            <li><span class="check">✓</span><span>Fast campus notices and communication</span></li>
            <li><span class="check">✓</span><span>Complaint and feedback management</span></li>
            <li><span class="check">✓</span><span>Role-based student, faculty and admin portals</span></li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section-tight">
  <div class="container">
    <div class="section-head">
      <div class="kicker">Campus services</div>
      <h2 class="section-title">Everything important, in one place.</h2>
      <p class="section-copy">A clean digital experience for everyday academic and campus activities.</p>
    </div>
    <div class="row g-4">
      <% String[] t={"Student Management","Attendance","Academic Courses","Campus Notices","Complaints","Feedback"}; String[] d={"Manage student records and profiles with a structured campus workflow.","Keep attendance information easy to access and understand.","Explore available courses, departments and academic information.","Publish and view important announcements from one central place.","Submit and manage campus concerns through a dedicated service.","Share feedback and help improve the campus experience."}; for(int i=0;i<t.length;i++){ %>
      <div class="col-md-6 col-lg-4">
        <div class="feature-card">
          <div class="feature-icon"><%=String.format("%02d",i+1)%></div>
          <h5><%=t[i]%></h5>
          <p><%=d[i]%></p>
        </div>
      </div>
      <% } %>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="cta">
      <div class="row align-items-center g-4">
        <div class="col-lg-8">
          <div class="kicker" style="color:#f1d28b">Campus portal</div>
          <h2 class="mt-2">Ready to access CampusCare?</h2>
          <p class="mb-0">Sign in to continue to your personalized student, faculty or administrator workspace.</p>
        </div>
        <div class="col-lg-4 text-lg-end">
          <a href="login.jsp" class="btn btn-gold btn-lg px-4">Sign in to CampusCare</a>
        </div>
      </div>
    </div>
  </div>
</section>

<footer class="footer">
  <div class="container">
    <div class="row g-4">
      <div class="col-lg-5">
        <div class="footer-title fs-4">CampusCare</div>
        <p class="mt-2 mb-0">Smart Campus Management System for a connected academic community.</p>
      </div>
      <div class="col-6 col-lg-3">
        <div class="footer-title mb-2">Quick links</div>
        <div class="d-grid gap-1"><a href="index1.jsp">Home</a><a href="courses">Courses</a><a href="notices">Notices</a></div>
      </div>
      <div class="col-6 col-lg-4">
        <div class="footer-title mb-2">Portal</div>
        <div class="d-grid gap-1"><a href="login.jsp">Login</a><a href="register.jsp">Student Registration</a></div>
      </div>
    </div>
<div class="footer-bottom text-center">
    © 2026 <strong>CampusCare</strong> — Smart Campus Management System.
    Empowering Students, Faculty &amp; Administration through a connected digital campus.
</div>
  </div>
</footer>
</body></html>