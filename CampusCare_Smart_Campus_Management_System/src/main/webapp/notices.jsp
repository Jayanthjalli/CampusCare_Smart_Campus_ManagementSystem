<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campuscare.model.Notice" %>
<%@ page import="com.campuscare.model.User" %>
<%
    List<Notice> list = (List<Notice>) request.getAttribute("notices");
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/index1.jsp");
        return;
    }

    String dashboardLink = request.getContextPath() + "/index1.jsp";
    String dashboardText = "← Home";

    if ("STUDENT".equalsIgnoreCase(u.getRole())) {
        dashboardLink = request.getContextPath() + "/student/dashboard.jsp";
        dashboardText = "← Student Dashboard";
    } else if ("FACULTY".equalsIgnoreCase(u.getRole())) {
        dashboardLink = request.getContextPath() + "/faculty/dashboard.jsp";
        dashboardText = "← Faculty Dashboard";
    } else if ("ADMIN".equalsIgnoreCase(u.getRole())) {
        dashboardLink = request.getContextPath() + "/admin/dashboard.jsp";
        dashboardText = "← Admin Dashboard";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Notices - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Campus Communication</div>
                <h1 class="mb-2 mt-1">Campus Notices</h1>
                <p>Important announcements for the CampusCare community.</p>
            </div>
            <a href="<%=dashboardLink%>" class="btn btn-outline-light"><%=dashboardText%></a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <% if ("ADMIN".equalsIgnoreCase(u.getRole()) || "FACULTY".equalsIgnoreCase(u.getRole())) { %>
        <div class="content-card p-4 p-md-5 mb-4">
            <div class="kicker">For Staff</div>
            <h4 class="fw-bold mt-1">Publish a Notice</h4>
            <p class="text-secondary">Share an important announcement with the campus community.</p>
            <form method="post" action="<%=request.getContextPath()%>/notices">
                <div class="mb-3">
                    <label class="form-label">Notice title</label>
                    <input name="title" class="form-control" placeholder="Enter notice title" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="4"
                              placeholder="Write the announcement..." required></textarea>
                </div>
                <button type="submit" class="btn btn-navy px-4">Publish Notice</button>
            </form>
        </div>
        <% } %>

        <div class="row g-4">
        <%
            if (list != null && !list.isEmpty()) {
                for (Notice n : list) {
        %>
            <div class="col-md-6">
                <div class="notice-card">
                    <div class="notice-date">Campus Announcement</div>
                    <h5><%=n.getTitle()%></h5>
                    <p><%=n.getDescription()%></p>
                    <div class="small text-secondary mt-3"><%=n.getCreatedAt()%></div>
                </div>
            </div>
        <%
                }
            } else {
        %>
            <div class="col-12">
                <div class="content-card p-5 text-center text-secondary">No notices available.</div>
            </div>
        <%
            }
        %>
        </div>
    </div>
</div>

<footer class="footer">
    <div class="container">
        <div class="footer-bottom text-center mt-0">CampusCare Communication Centre</div>
    </div>
</footer>
</body>
</html>
