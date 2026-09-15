<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campuscare.model.Feedback" %>
<%@ page import="com.campuscare.model.User" %>
<%
    List<Feedback> list = (List<Feedback>) request.getAttribute("feedback");
    User u = (User) session.getAttribute("user");

    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/index1.jsp");
        return;
    }

    String dashboardLink = request.getContextPath() + "/index1.jsp";
    String dashboardText = "← Home";

    if ("STUDENT".equalsIgnoreCase(u.getRole())) {
        dashboardLink = "student/dashboard.jsp";
        dashboardText = "← Student Dashboard";
    } else if ("FACULTY".equalsIgnoreCase(u.getRole())) {
        dashboardLink = "faculty/dashboard.jsp";
        dashboardText = "← Faculty Dashboard";
    } else if ("ADMIN".equalsIgnoreCase(u.getRole())) {
        dashboardLink = "admin/dashboard.jsp";
        dashboardText = "← Admin Dashboard";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Feedback - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Community Voice</div>
                <h1 class="mb-2 mt-1">Campus Feedback</h1>
                <p>Share feedback and help make the campus experience better.</p>
            </div>
            <a href="<%=dashboardLink%>" class="btn btn-outline-light"><%=dashboardText%></a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <% if ("STUDENT".equalsIgnoreCase(u.getRole())) { %>
        <div class="content-card p-4 p-md-5 mb-4">
            <div class="kicker">Your Voice Matters</div>
            <h4 class="fw-bold mt-1">Share Your Feedback</h4>
            <p class="text-secondary">Tell us about your experience with CampusCare and campus services.</p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger"><%=request.getAttribute("error")%></div>
            <% } %>

            <form method="post" action="<%=request.getContextPath()%>/feedback">
                <div class="mb-3">
                    <label class="form-label">Rating</label>
                    <select name="rating" class="form-select" required>
                        <option value="">Select Rating</option>
                        <option value="5">5 - Excellent</option>
                        <option value="4">4 - Very Good</option>
                        <option value="3">3 - Good</option>
                        <option value="2">2 - Fair</option>
                        <option value="1">1 - Poor</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Comments</label>
                    <textarea name="comments" class="form-control" rows="4"
                              placeholder="Write your feedback..." required></textarea>
                </div>

                <button type="submit" class="btn btn-navy px-4">Submit Feedback</button>
            </form>
        </div>
        <% } %>

        <div class="table-card">
            <div class="p-3 p-md-4 border-bottom">
                <h5 class="fw-bold mb-1">Feedback Received</h5>
                <p class="text-secondary mb-0 small">Community feedback available to authorized users.</p>
            </div>

            <div style="overflow-x:hidden;">
                <table class="table table-fixed">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Rating</th>
                            <th>Comments</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (list != null && !list.isEmpty()) {
                            for (Feedback f : list) {
                    %>
                        <tr>
                            <td class="fw-semibold"><%=f.getStudentName()%></td>
                            <td><span class="soft-badge"><%=f.getRating()%>/5</span></td>
                            <td><%=f.getComments()%></td>
                            <td><%=f.getCreatedAt()%></td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="4" class="text-center text-secondary py-4">No feedback available.</td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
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
