<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.*,com.campuscare.model.Course,com.campuscare.model.User"%>

<%
    List<Course> list = (List<Course>) request.getAttribute("courses");

    User u = (User) session.getAttribute("user");

    String dashboardLink = "index.jsp";
    String dashboardText = "← Home";

    if (u != null) {

        if ("STUDENT".equalsIgnoreCase(u.getRole())) {
            dashboardLink = "student/dashboard.jsp";
            dashboardText = "← Student Dashboard";
        }

        else if ("FACULTY".equalsIgnoreCase(u.getRole())) {
            dashboardLink = "faculty/dashboard.jsp";
            dashboardText = "← Faculty Dashboard";
        }

        else if ("ADMIN".equalsIgnoreCase(u.getRole())) {
            dashboardLink = "admin/dashboard.jsp";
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