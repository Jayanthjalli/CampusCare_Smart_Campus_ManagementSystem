<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campuscare.model.Faculty" %>
<%
    List<Faculty> list = (List<Faculty>) request.getAttribute("faculty");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Faculty - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Administration</div>
                <h1 class="mb-2 mt-1">Faculty Directory</h1>
                <p>View faculty members and their academic roles.</p>
            </div>
            <a href="dashboard.jsp" class="btn btn-outline-light">← Dashboard</a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <div class="table-card">
            <div class="p-3 p-md-4 border-bottom">
                <h5 class="fw-bold mb-1">Faculty Members</h5>
                <p class="text-secondary mb-0 small">Academic staff directory.</p>
            </div>
            <div style="overflow-x:auto;">
                <table class="table table-fixed">
                    <thead><tr><th>ID</th><th>Name</th><th>Employee ID</th><th>Department</th><th>Designation</th></tr></thead>
                    <tbody>
                    <%
                        if (list != null && !list.isEmpty()) {
                            for (Faculty f : list) {
                    %>
                        <tr>
                            <td><%=f.getFacultyId()%></td>
                            <td class="fw-semibold"><%=f.getName()%></td>
                            <td><span class="soft-badge"><%=f.getEmployeeId()%></span></td>
                            <td><%=f.getDepartment()%></td>
                            <td><%=f.getDesignation()%></td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr><td colspan="5" class="text-center text-secondary py-4">No faculty records found.</td></tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<footer class="footer"><div class="container"><div class="footer-bottom text-center mt-0">CampusCare Administrator Portal</div></div></footer>
</body>
</html>
