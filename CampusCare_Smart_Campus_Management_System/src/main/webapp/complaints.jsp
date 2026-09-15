<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campuscare.model.Complaint" %>
<%@ page import="com.campuscare.model.User" %>
<%
    List<Complaint> list = (List<Complaint>) request.getAttribute("complaints");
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
<title>Complaints - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Student Services</div>
                <h1 class="mb-2 mt-1">Complaints &amp; Support</h1>
                <p>Raise concerns and follow their progress through the campus support process.</p>
            </div>
            <a href="<%=dashboardLink%>" class="btn btn-outline-light"><%=dashboardText%></a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <% if ("STUDENT".equalsIgnoreCase(u.getRole())) { %>
        <div class="content-card p-4 p-md-5 mb-4">
            <div class="kicker">Student Support</div>
            <h4 class="fw-bold mt-1">Submit a Complaint</h4>
            <p class="text-secondary">Describe your concern clearly so the administration can respond.</p>
            <form method="post" action="<%=request.getContextPath()%>/complaints">
                <div class="mb-3">
                    <label class="form-label">Subject</label>
                    <input name="subject" class="form-control" placeholder="What is the issue?" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <textarea name="description" class="form-control" rows="4"
                              placeholder="Describe your complaint..." required></textarea>
                </div>
                <button type="submit" class="btn btn-navy px-4">Submit Complaint</button>
            </form>
        </div>
        <% } %>

        <div class="table-card">
            <div class="p-3 p-md-4 border-bottom">
                <h5 class="fw-bold mb-1">Complaint Records</h5>
                <p class="text-secondary mb-0 small">Current complaints and their status.</p>
            </div>
            <div style="overflow-x:hidden;">
                <table class="table table-fixed">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Subject</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        if (list != null && !list.isEmpty()) {
                            for (Complaint c : list) {
                    %>
                        <tr>
                            <td class="fw-semibold"><%=c.getStudentName() == null ? "-" : c.getStudentName()%></td>
                            <td><%=c.getSubject()%></td>
                            <td><%=c.getDescription()%></td>
                            <td>
                                <span class="soft-badge <%= "RESOLVED".equalsIgnoreCase(c.getStatus()) ? "status-resolved" :
                                    ("IN_PROGRESS".equalsIgnoreCase(c.getStatus()) ? "status-progress" : "status-pending") %>">
                                    <%=c.getStatus()%>
                                </span>
                            </td>
                            <td>
                            <% if ("ADMIN".equalsIgnoreCase(u.getRole())) { %>
                                <form method="post" action="<%=request.getContextPath()%>/complaints">
                                    <input type="hidden" name="action" value="update">
                                    <input type="hidden" name="id" value="<%=c.getComplaintId()%>">
                                    <div class="d-flex gap-2 flex-wrap">
                                        <select name="status" class="form-select form-select-sm">
                                            <option value="PENDING" <%= "PENDING".equalsIgnoreCase(c.getStatus()) ? "selected" : "" %>>PENDING</option>
                                            <option value="IN_PROGRESS" <%= "IN_PROGRESS".equalsIgnoreCase(c.getStatus()) ? "selected" : "" %>>IN_PROGRESS</option>
                                            <option value="RESOLVED" <%= "RESOLVED".equalsIgnoreCase(c.getStatus()) ? "selected" : "" %>>RESOLVED</option>
                                        </select>
                                        <button type="submit" class="btn btn-sm btn-success">Update</button>
                                    </div>
                                </form>
                            <% } else { %>
                                <span class="small text-secondary">Under review</span>
                            <% } %>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr>
                            <td colspan="5" class="text-center text-secondary py-4">No complaints available.</td>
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
        <div class="footer-bottom text-center mt-0">CampusCare Student Services</div>
    </div>
</footer>
</body>
</html>
