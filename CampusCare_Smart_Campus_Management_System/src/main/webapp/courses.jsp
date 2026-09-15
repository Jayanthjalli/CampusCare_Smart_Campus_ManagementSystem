<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.*,com.campuscare.model.Course,com.campuscare.model.User,com.campuscare.model.Department"%>

<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/index1.jsp");
        return;
    }

    List<Course> list = (List<Course>) request.getAttribute("courses");
    List<Department> departments = (List<Department>) request.getAttribute("departments");

    String dashboardLink = request.getContextPath() + "/index1.jsp";
    String dashboardText = "← Home";

    if (u != null) {

        if ("STUDENT".equalsIgnoreCase(u.getRole())) {
            dashboardLink = request.getContextPath() + "/student/dashboard.jsp";
            dashboardText = "← Student Dashboard";
        }

        else if ("FACULTY".equalsIgnoreCase(u.getRole())) {
            dashboardLink = request.getContextPath() + "/faculty/dashboard.jsp";
            dashboardText = "← Faculty Dashboard";
        }

        else if ("ADMIN".equalsIgnoreCase(u.getRole())) {
            dashboardLink = request.getContextPath() + "/admin/dashboard.jsp";
            dashboardText = "← Admin Dashboard";
        }
    }
%>

<!DOCTYPE html>

<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Courses - CampusCare</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link href="css/style.css" rel="stylesheet">

</head>

<body>

    <!-- PAGE HEADER -->

    <div class="page-banner">

        <div class="container">

            <div class="d-flex flex-wrap
                        align-items-center
                        justify-content-between
                        gap-3">

                <div>

                    <div class="kicker"
                         style="color:#f1d28b">
                        Academics
                    </div>

                    <h1 class="mb-2 mt-1">
                        Academic Courses
                    </h1>

                    <p>
                        Explore courses and department offerings.
                    </p>

                </div>

                <!-- DASHBOARD BACK BUTTON -->

                <a href="<%= dashboardLink %>"
                   class="btn btn-outline-light">

                    <%= dashboardText %>

                </a>

            </div>

        </div>

    </div>


    <!-- PAGE BODY -->

    <div class="page-body">

        <div class="container">

            <div class="table-card">

                <% if ("ADMIN".equalsIgnoreCase(u.getRole())) { %>
                <div class="content-card m-3 m-md-4 p-4">
                    <div class="kicker">Administration</div>
                    <h5 class="fw-bold mt-1">Add Course</h5>
                    <% if (request.getAttribute("courseError") != null) { %><div class="alert alert-danger"><%=request.getAttribute("courseError")%></div><% } %>
                    <% if ("course".equals(request.getParameter("success"))) { %><div class="alert alert-success">Course added successfully.</div><% } %>
                    <form method="post" action="<%=request.getContextPath()%>/courses">
                        <div class="row g-3">
                            <div class="col-md-3"><label class="form-label">Course Code</label><input name="courseCode" class="form-control" required></div>
                            <div class="col-md-4"><label class="form-label">Course Name</label><input name="courseName" class="form-control" required></div>
                            <div class="col-md-2"><label class="form-label">Department</label><select name="departmentId" class="form-select" required><option value="">Select</option><% if(departments!=null){ for(Department d:departments){ %><option value="<%=d.getDepartmentId()%>"><%=d.getDepartmentName()%></option><% }} %></select></div>
                            <div class="col-md-2"><label class="form-label">Credits</label><input name="credits" type="number" min="1" class="form-control" required></div>
                            <div class="col-md-1 d-flex align-items-end"><button type="submit" class="btn btn-navy w-100">Add</button></div>
                        </div>
                    </form>
                </div>
                <% } %>

                <div class="p-3 p-md-4 border-bottom">

                    <h5 class="fw-bold mb-1">
                        Course Catalogue
                    </h5>

                    <p class="text-secondary mb-0 small">
                        Available academic courses
                        and credit information.
                    </p>

                </div>


                <div class="table-responsive">

                    <table class="table table-fixed">

                        <thead>

                            <tr>

                                <th>Code</th>

                                <th>Course Name</th>

                                <th>Department</th>

                                <th>Credits</th>

                            </tr>

                        </thead>


                        <tbody>

                            <%
                            if (list != null && !list.isEmpty()) {

                                for (Course c : list) {
                            %>

                            <tr>

                                <td>
                                    <span class="soft-badge">
                                        <%= c.getCourseCode() %>
                                    </span>
                                </td>

                                <td class="fw-semibold">
                                    <%= c.getCourseName() %>
                                </td>

                                <td>
                                    <%= c.getDepartmentName() %>
                                </td>

                                <td>
                                    <%= c.getCredits() %>
                                </td>

                            </tr>

                            <%
                                }

                            } else {
                            %>

                            <tr>

                                <td colspan="4"
                                    class="text-center py-5">

                                    No courses available.

                                </td>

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


    <!-- FOOTER -->

    <footer class="footer">

        <div class="container">

            <div class="footer-bottom text-center mt-0">

                CampusCare Academic Services

            </div>

        </div>

    </footer>

</body>

</html>