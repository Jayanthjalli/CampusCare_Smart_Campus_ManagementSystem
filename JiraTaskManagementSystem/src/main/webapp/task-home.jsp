<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.jira.model.Task" %>
<%@ page import="com.jira.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("loginUser.jsp");
        return;
    }
    @SuppressWarnings("unchecked")


    List<Task> tasks =(List<Task>)request.getAttribute("tasks");

    int total = tasks == null ? 0 : tasks.size();
    int todo = 0;
    int progress = 0;
    int done = 0;

    if (tasks != null) {

        for (Task t : tasks) {

            if ("TODO".equals(t.getStatus())) {
                todo++;
            }

            else if ("IN_PROGRESS".equals(t.getStatus())) {
                progress++;
            }

            else if ("DONE".equals(t.getStatus())) {
                done++;
            }
        }
    }

    String role = user.getRole();

    String initial = user.getName()
                         .substring(0, 1)
                         .toUpperCase();
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Dashboard | TaskFlow</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet"
      href="css/style.css">

</head>


<body class="dashboard-page">


<div class="app-layout">


    <!-- SIDEBAR -->

    <aside class="sidebar">

        <div class="sidebar-logo">

            <div class="logo-icon">
                <i class="bi bi-kanban-fill"></i>
            </div>

            <span>TaskFlow</span>

        </div>


        <nav class="sidebar-nav">

            <div class="nav-title">
                WORKSPACE
            </div>


            <a href="TaskListServlet"
               class="nav-item active">

                <i class="bi bi-grid-1x2-fill"></i>

                <span>Dashboard</span>

            </a>


            <a href="TaskListServlet"
               class="nav-item">

                <i class="bi bi-list-task"></i>

                <span>All Tasks</span>

            </a>


            <a href="create-task.jsp"
               class="nav-item">

                <i class="bi bi-plus-square"></i>

                <span>Create Task</span>

            </a>


            <div class="nav-title">
                ACCOUNT
            </div>


            <a href="#"
               class="nav-item">

                <i class="bi bi-person-circle"></i>

                <span>Profile</span>

            </a>


            <a href="LogoutServlet"
               class="nav-item logout-link">

                <i class="bi bi-box-arrow-right"></i>

                <span>Logout</span>

            </a>

        </nav>


        <div class="sidebar-user">

            <div class="user-avatar">
                <%= initial %>
            </div>

            <div class="user-info">

                <strong>
                    <%= user.getName() %>
                </strong>

                <small>
                    <%= role %>
                </small>

            </div>

        </div>

    </aside>



    <!-- MAIN CONTENT -->

    <main class="main-content">


        <!-- TOPBAR -->

        <header class="topbar">

            <div>

                <h1>Dashboard</h1>

                <p>
                    Manage and track your tasks
                </p>

            </div>


            <div class="topbar-actions">

                <a href="create-task.jsp"
                   class="create-btn">

                    <i class="bi bi-plus-lg"></i>

                    <span>Create Task</span>

                </a>


                <div class="top-avatar">

                    <%= initial %>

                </div>

            </div>

        </header>



        <!-- WELCOME -->

        <section class="welcome-card">

            <div>

                <span class="welcome-label">
                    YOUR WORKSPACE
                </span>

                <h2>
                    Welcome back,
                    <%= user.getName() %> 👋
                </h2>

                <p>
                    Here's what's happening with your
                    tasks today.
                </p>

            </div>

            <div class="welcome-icon">

                <i class="bi bi-kanban"></i>

            </div>

        </section>



        <!-- STATISTICS -->

        <section class="stats-grid">


            <div class="stat-card">

                <div class="stat-icon total-icon">

                    <i class="bi bi-list-check"></i>

                </div>

                <div>

                    <span>Total Tasks</span>

                    <strong>
                        <%= total %>
                    </strong>

                </div>

            </div>



            <div class="stat-card">

                <div class="stat-icon todo-icon">

                    <i class="bi bi-circle"></i>

                </div>

                <div>

                    <span>To Do</span>

                    <strong>
                        <%= todo %>
                    </strong>

                </div>

            </div>



            <div class="stat-card">

                <div class="stat-icon progress-icon">

                    <i class="bi bi-arrow-repeat"></i>

                </div>

                <div>

                    <span>In Progress</span>

                    <strong>
                        <%= progress %>
                    </strong>

                </div>

            </div>



            <div class="stat-card">

                <div class="stat-icon done-icon">

                    <i class="bi bi-check-circle"></i>

                </div>

                <div>

                    <span>Completed</span>

                    <strong>
                        <%= done %>
                    </strong>

                </div>

            </div>

        </section>



        <!-- TASK SECTION -->

        <section class="task-panel">


            <div class="panel-header">

                <div>

                    <h3>Recent Tasks</h3>

                    <p>
                        View and manage your project tasks
                    </p>

                </div>


                <a href="create-task.jsp"
                   class="outline-btn">

                    <i class="bi bi-plus-lg"></i>

                    New Task

                </a>

            </div>



            <div class="table-container">

                <table class="task-table">

                    <thead>

                        <tr>

                            <th>Task</th>

                            <th>Status</th>

                            <th>Priority</th>

                            <th>Due Date</th>

                            <th>Actions</th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (tasks != null && !tasks.isEmpty()) {

                            for (Task task : tasks) {
                    %>


                        <tr>

                            <td data-label="Task">

                                <div class="task-title">

                                    <div class="task-mini-icon">

                                        <i class="bi bi-check2-square"></i>

                                    </div>

                                    <div>

                                        <strong>
                                            <%= task.getTitle() %>
                                        </strong>

                                        <small>
                                            #TASK-<%= task.getId() %>
                                        </small>

                                    </div>

                                </div>

                            </td>


                            <td data-label="Status">

                                <%
                                    String statusClass = "";

                                    if ("TODO".equals(task.getStatus())) {
                                        statusClass = "status-todo";
                                    }

                                    else if ("IN_PROGRESS".equals(task.getStatus())) {
                                        statusClass = "status-progress";
                                    }

                                    else if ("DONE".equals(task.getStatus())) {
                                        statusClass = "status-done";
                                    }
                                %>

                                <span class="status-badge <%= statusClass %>">

        <%= task.getStatus().replace("_", " ") %>

                                </span>

                            </td>


                            <td data-label="Priority">

                                <%
                                    String priorityClass = "";

                                    if ("HIGH".equals(task.getPriority())) {
                                        priorityClass = "priority-high";
                                    }

                                    else if ("MEDIUM".equals(task.getPriority())) {
                                        priorityClass = "priority-medium";
                                    }

                                    else {
                                        priorityClass = "priority-low";
                                    }
                                %>

                                <span class="priority-badge <%= priorityClass %>">

                                    <i class="bi bi-flag-fill"></i>

                                    <%= task.getPriority() %>

                                </span>

                            </td>


                            <td data-label="Due Date">

                                <span class="due-date">

                                    <i class="bi bi-calendar3"></i>

                                    <%= task.getDueDate() == null
                                        ? "No deadline"
                                        : task.getDueDate() %>

                                </span>

                            </td>


                            <td data-label="Actions">

                                <div class="action-buttons">

                                    <a href="UpdateTaskServlet?id=<%= task.getId() %>"
                                       class="action-btn edit-btn"
                                       title="Edit">

                                        <i class="bi bi-pencil"></i>

                                    </a>


                                    <a href="DeleteTaskServlet?id=<%= task.getId() %>"
                                       class="action-btn delete-btn"
                                       title="Delete"
                                       onclick="return confirm('Are you sure you want to delete this task?');">

                                        <i class="bi bi-trash3"></i>

                                    </a>

                                </div>

                            </td>

                        </tr>


                    <%
                            }

                        } else {
                    %>


                        <tr>

                            <td colspan="5">

                                <div class="empty-state">

                                    <div class="empty-icon">

                                        <i class="bi bi-inbox"></i>

                                    </div>

                                    <h4>No tasks yet</h4>

                                    <p>
                                        Create your first task to
                                        get started.
                                    </p>

                                    <a href="create-task.jsp"
                                       class="create-btn">

                                        <i class="bi bi-plus-lg"></i>

                                        Create Task

                                    </a>

                                </div>

                            </td>

                        </tr>


                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </section>


    </main>

</div>


</body>

</html>