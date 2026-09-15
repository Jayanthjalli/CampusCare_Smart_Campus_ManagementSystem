<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.campuscare.model.Student" %>
<%
    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Students - CampusCare</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="../css/style.css" rel="stylesheet">
</head>
<body>
<div class="page-banner">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-between gap-3">
            <div>
                <div class="kicker" style="color:#f1d28b">Administration</div>
                <h1 class="mb-2 mt-1">Student Management</h1>
                <p>Search and manage student records.</p>
            </div>
            <a href="../dashboard.jsp" class="btn btn-outline-light" style="display:none">Dashboard</a>
            <a href="dashboard.jsp" class="btn btn-outline-light">← Dashboard</a>
        </div>
    </div>
</div>

<div class="page-body">
    <div class="container">
        <div class="search-bar mb-4">
            <form method="get" action="<%=request.getContextPath()%>/admin/students" class="row g-2 align-items-center">
                <div class="col-lg-8">
                    <input name="search" class="form-control" value="<%=request.getParameter("search") == null ? "" : request.getParameter("search")%>"
                           placeholder="Search by name, roll number or course">
                </div>
                <div class="col-lg-2">
                    <button type="submit" class="btn btn-navy w-100">Search</button>
                </div>
                <div class="col-lg-2">
                    <a href="<%=request.getContextPath()%>/admin/students" class="btn btn-outline-secondary w-100">Reset</a>
                </div>
            </form>
        </div>

        <div class="table-card">
            <div class="p-3 p-md-4 border-bottom">
                <h5 class="fw-bold mb-1">Student Records</h5>
                <p class="text-secondary mb-0 small">Manage the students currently available in the system.</p>
            </div>
            <div class="table-responsive" style="overflow-x:auto;">
                <table class="table table-fixed">
                    <thead>
                        <tr><th>ID</th><th>Name</th><th>Roll</th><th>Course</th><th>Department</th><th>Action</th></tr>
                    </thead>
                    <tbody>
                    <%
                        if (students != null && !students.isEmpty()) {
                            for (Student s : students) {
                    %>
                        <tr>
                            <td><%=s.getStudentId()%></td>
                            <td class="fw-semibold"><%=s.getName()%></td>
                            <td><span class="soft-badge"><%=s.getRollNumber()%></span></td>
                            <td><%=s.getCourse()%></td>
                            <td><%=s.getDepartment()%></td>
                            <td>
                                <form method="post" action="<%=request.getContextPath()%>/admin/students"
                                      onsubmit="return confirm('Delete this student record?');">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%=s.getStudentId()%>">
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                                </form>
                            </td>
                        </tr>
                    <%
                            }
                        } else {
                    %>
                        <tr><td colspan="6" class="text-center text-secondary py-4">No students found.</td></tr>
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
    <div class="container"><div class="footer-bottom text-center mt-0">CampusCare Administrator Portal</div></div>
</footer>
</body>
</html>
