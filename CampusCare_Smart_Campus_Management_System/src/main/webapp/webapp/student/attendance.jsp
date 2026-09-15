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
<title>Attendance - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Student Academics</div>
                <h1 class="mb-2 mt-1">Attendance</h1>
                <p>Review your course attendance at a glance.</p>
            </div>
            <a href="dashboard.jsp" class="btn btn-outline-light">← Dashboard</a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <div class="row g-4 mb-4">
            <div class="col-md-4"><div class="stat-card"><div class="stat-number">83%</div><div class="stat-label">Overall attendance</div></div></div>
            <div class="col-md-4"><div class="stat-card"><div class="stat-number">5</div><div class="stat-label">Active courses</div></div></div>
            <div class="col-md-4"><div class="stat-card"><div class="stat-number">Good</div><div class="stat-label">Current status</div></div></div>
        </div>

        <div class="table-card">
            <div class="p-3 p-md-4 border-bottom">
                <h5 class="fw-bold mb-1">Course Attendance</h5>
                <p class="text-secondary mb-0 small">Attendance information provided by the academic system.</p>
            </div>
            <div style="overflow-x:auto;">
                <table class="table table-fixed">
                    <thead><tr><th>Course</th><th>Total Classes</th><th>Present</th><th>Percentage</th></tr></thead>
                    <tbody>
                        <tr><td class="fw-semibold">Advanced Java</td><td>3</td><td>2</td><td><span class="soft-badge status-pending">66.67%</span></td></tr>
                        <tr><td class="fw-semibold">Database Management Systems</td><td>2</td><td>2</td><td><span class="soft-badge status-resolved">100%</span></td></tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="content-card p-4 mt-4">
            <div class="small text-secondary">
                Attendance is currently a display-only module because this project contains no attendance DAO, servlet, or database table.
            </div>
        </div>
    </div>
</div>

<footer class="footer"><div class="container"><div class="footer-bottom text-center mt-0">CampusCare Student Portal</div></div></footer>
</body>
</html>
