<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.campuscare.model.User" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Attendance Management - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Faculty Academics</div>
                <h1 class="mb-2 mt-1">Attendance Management</h1>
                <p>Manage attendance activities from your faculty workspace.</p>
            </div>
            <a href="dashboard.jsp" class="btn btn-outline-light">← Dashboard</a>
        </div>
    </div>
</div>
<div class="page-body">
    <div class="container">
        <div class="content-card p-4 p-md-5">
            <div class="kicker">Attendance Module</div>
            <h3 class="fw-bold mt-1">Faculty Attendance Workspace</h3>
            <p class="text-secondary">
                The project currently has no attendance DAO, servlet, or database table, so this screen is navigation-only.
            </p>
            <div class="row g-3 mt-2">
                <div class="col-md-4"><div class="stat-card"><div class="stat-number">01</div><div class="stat-label">Select course</div></div></div>
                <div class="col-md-4"><div class="stat-card"><div class="stat-number">02</div><div class="stat-label">Record attendance</div></div></div>
                <div class="col-md-4"><div class="stat-card"><div class="stat-number">03</div><div class="stat-label">Review results</div></div></div>
            </div>
        </div>
    </div>
</div>
<footer class="footer"><div class="container"><div class="footer-bottom text-center mt-0">CampusCare Faculty Portal</div></div></footer>
</body>
</html>
