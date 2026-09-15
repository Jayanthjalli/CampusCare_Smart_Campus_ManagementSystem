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
<title>Admin Dashboard - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="../css/style.css" rel="stylesheet">
</head>
<body>
<nav class="portal-nav">
    <div class="container d-flex align-items-center justify-content-between py-2">
        <a class="portal-brand text-white" href="../index1.jsp"><span class="brand-mark">CC</span>CampusCare</a>
        <div class="d-flex align-items-center gap-3">
            <span class="portal-user d-none d-md-inline">Administrator · <strong class="text-white"><%=u.getName()%></strong></span>
            <a class="btn btn-outline-light btn-sm px-3" href="../logout">Logout</a>
        </div>
    </div>
</nav>

<div class="page-body">
    <div class="container">
        <div class="dashboard-hero mb-4">
            <div class="row align-items-center g-3">
                <div class="col-lg-8">
                    <span class="role-pill">ADMINISTRATOR</span>
                    <h1 class="mt-3 mb-2">Good day, <%=u.getName()%>.</h1>
                    <p class="text-secondary mb-0">Your central control center for managing the CampusCare community.</p>
                </div>
                <div class="col-lg-4 text-lg-end">
                    <a class="btn btn-navy px-4" href="../index1.jsp">Visit public site</a>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <%
            String[][] cards = {
                {"Students", "students", "Manage student profiles and campus records."},
                {"Faculty", "faculty", "View faculty members and academic information."},
                {"Courses", "../courses", "Explore courses and department information."},
                {"Notices", "../notices", "Publish and manage important campus notices."},
                {"Complaints", "../complaints", "Review and resolve student complaints."},
                {"Feedback", "../feedback", "View feedback submitted by students."}
            };
            for (String[] c : cards) {
            %>
            <div class="col-md-6 col-lg-4">
                <div class="dashboard-card">
                    <h5><%=c[0]%></h5>
                    <p><%=c[2]%></p>
                    <a class="card-arrow" href="<%=c[1]%>">Open module →</a>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</div>

<footer class="footer mt-0">
    <div class="container">
        <div class="footer-bottom text-center mt-0">CampusCare Administrator Portal</div>
    </div>
</footer>
</body>
</html>
