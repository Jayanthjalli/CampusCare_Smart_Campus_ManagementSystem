<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Login - CampusCare</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"><link href="css/style.css" rel="stylesheet"></head><body class="auth-page">
<div class="container auth-shell">
  <div class="row justify-content-center w-100">
    <div class="col-12 col-lg-10">
      <div class="auth-card">
        <div class="row g-0">
          <div class="col-lg-5">
            <div class="auth-side d-flex flex-column justify-content-between">
              <div>
                <a href="index1.jsp" class="back-link">← Back to CampusCare</a>
                <div class="mt-5"><span class="eyebrow">Campus portal</span>
                  <h1 class="mt-4">Welcome back.</h1>
                  <p class="mt-3">Sign in to access your academic and campus services from one secure workspace.</p>
                </div>
              </div>
              <div class="mt-5 small">
                <div class="mb-2 fw-bold">Available portals</div>
                <div>Student • Faculty • Administrator</div>
              </div>
            </div>
          </div>
          <div class="col-lg-7">
            <div class="auth-form">
              <div class="kicker">Sign in</div>
              <h2 class="mt-2 mb-2">CampusCare Login</h2>
              <p class="text-secondary mb-4">Enter your registered email and password.</p>
              <% if(request.getAttribute("error")!=null){%><div class="alert alert-danger"><%=request.getAttribute("error")%></div><%}%>
              <% if("1".equals(request.getParameter("registered"))){%><div class="alert alert-success">Registration successful. Please login.</div><%}%>
              <form method="post" action="login">
                <div class="mb-3"><label class="form-label">Email address</label><input type="email" name="email" class="form-control" placeholder="you@example.com" required></div>
                <div class="mb-4"><label class="form-label">Password</label><input type="password" name="password" class="form-control" placeholder="Enter your password" required></div>
                <button class="btn btn-navy w-100 py-3">Sign in to portal</button>
              </form>
              <div class="text-center mt-4">New student? <a href="register.jsp" class="fw-bold" style="color:#1d5fd1">Create an account</a></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</body></html>