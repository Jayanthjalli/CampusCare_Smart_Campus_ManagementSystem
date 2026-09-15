<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.campuscare.dao.StudentDAO" %>
<%@ page import="com.campuscare.model.User" %>
<%@ page import="com.campuscare.model.Student" %>
<%
    User u = (User) session.getAttribute("user");

    if (u == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    Student s = new StudentDAO().getByUserId(u.getUserId());

    if (s == null) {
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile - CampusCare</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<nav class="portal-nav">
    <div class="container d-flex align-items-center justify-content-between py-2">
        <a class="portal-brand text-white" href="dashboard.jsp">
            <span class="brand-mark">CC</span>CampusCare
        </a>
        <div class="d-flex gap-2">
            <a class="btn btn-outline-light btn-sm" href="dashboard.jsp">Dashboard</a>
            <a class="btn btn-outline-light btn-sm" href="../logout">Logout</a>
        </div>
    </div>
</nav>
<div class="page-body">
    <div class="container py-5">
        <div class="content-card p-5 text-center">
            <h2>Student Profile Not Found</h2>
            <p class="text-secondary">No student record is associated with your account.</p>
            <a href="dashboard.jsp" class="btn btn-navy">← Back to Dashboard</a>
        </div>
    </div>
</div>
</body>
</html>
<%
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile - CampusCare</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="../css/style.css" rel="stylesheet">
</head>
<body>
<nav class="portal-nav">
    <div class="container d-flex align-items-center justify-content-between py-2">
        <a class="portal-brand text-white" href="dashboard.jsp">
            <span class="brand-mark">CC</span>CampusCare
        </a>
        <div class="d-flex gap-2">
            <a class="btn btn-outline-light btn-sm" href="dashboard.jsp">Dashboard</a>
            <a class="btn btn-outline-light btn-sm" href="../logout">Logout</a>
        </div>
    </div>
</nav>

<div class="page-body">
    <div class="container">
        <div class="dashboard-hero mb-4">
            <span class="role-pill">STUDENT PROFILE</span>
            <h1 class="mt-3 mb-2">Your Profile</h1>
            <p class="text-secondary mb-0">Personal and academic information associated with your CampusCare account.</p>
        </div>

        <div class="content-card p-4 p-md-5">
            <div class="row g-4">
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Name</div><div class="profile-value"><%=s.getName()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Email</div><div class="profile-value"><%=s.getEmail()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Roll Number</div><div class="profile-value"><%=s.getRollNumber()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Course</div><div class="profile-value"><%=s.getCourse()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Department</div><div class="profile-value"><%=s.getDepartment()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Semester</div><div class="profile-value"><%=s.getSemester()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Phone</div><div class="profile-value"><%=s.getPhone()%></div></div></div>
                <div class="col-md-6"><div class="profile-row"><div class="profile-label">Address</div><div class="profile-value"><%=s.getAddress()%></div></div></div>
            </div>
            <a href="dashboard.jsp" class="btn btn-navy mt-4 px-4">← Back to Dashboard</a>
        </div>
    </div>
</div>

<footer class="footer">
    <div class="container">
        <div class="footer-bottom text-center mt-0">
            © 2026 <strong>CampusCare</strong> — Smart Campus Management System.
            Empowering Students, Faculty &amp; Administration through a connected digital campus.
        </div>
    </div>
</footer>
</body>
</html>
