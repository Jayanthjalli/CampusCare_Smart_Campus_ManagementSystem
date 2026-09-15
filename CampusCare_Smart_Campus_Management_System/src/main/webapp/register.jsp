<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Register - CampusCare</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body class="auth-page">
<div class="container auth-shell">
  <div class="row justify-content-center w-100">
    <div class="col-12 col-lg-10">
      <div class="auth-card">
        <div class="row g-0">
          <div class="col-lg-4">
            <div class="auth-side">
              <a href="index1.jsp" class="back-link">← CampusCare Home</a>
              <div class="mt-5"><span class="eyebrow">Student portal</span>
                <h1 class="mt-4">Start your campus journey.</h1>
                <p class="mt-3">Create your student account and access academic and campus services online.</p>
              </div>
              <div class="mt-5">
                <div class="small fw-bold mb-2">Registration includes</div>
                <div class="small">Profile • Courses • Attendance • Notices • Feedback</div>
              </div>
            </div>
          </div>
          <div class="col-lg-8">
            <div class="auth-form">
              <div class="kicker">New account</div>
              <h2 class="mt-2 mb-2">Student Registration</h2>
              <p class="text-secondary mb-4">Fill in your details to create your CampusCare account.</p>
              <% if(request.getAttribute("error")!=null){%><div class="alert alert-danger"><%=request.getAttribute("error")%></div><%}%>
              <form method="post" action="register">
                <div class="row g-3">
                  <div class="col-md-6"><label class="form-label">Full name</label><input name="name" class="form-control" placeholder="Your full name" required></div>
                  <div class="col-md-6"><label class="form-label">Email address</label><input type="email" name="email" class="form-control" placeholder="you@example.com" required></div>
                  <div class="col-md-6"><label class="form-label">Password</label><input type="password" name="password" class="form-control" placeholder="Create password" required></div>
                  <div class="col-md-6"><label class="form-label">Roll number</label><input name="rollNumber" class="form-control" placeholder="e.g. MCA001" required></div>
                  <div class="col-md-6"><label class="form-label">Course</label><input name="course" class="form-control" value="MCA"></div>
                  <div class="col-md-6"><label class="form-label">Department</label><input name="department" class="form-control" value="Computer Science"></div>
                  <div class="col-md-6"><label class="form-label">Semester</label><input type="number" name="semester" class="form-control" min="1" max="8" value="3"></div>
                  <div class="col-md-6"><label class="form-label">Phone</label><input name="phone" class="form-control" placeholder="Phone number"></div>
                  <div class="col-12"><label class="form-label">Address</label><textarea name="address" class="form-control" rows="3" placeholder="Your address"></textarea></div>
                </div>
                <div class="d-flex flex-wrap gap-2 mt-4">
                  <button class="btn btn-navy px-4 py-2">Create student account</button>
                  <a class="btn btn-outline-secondary px-4 py-2" href="login.jsp">Back to login</a>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</body></html>