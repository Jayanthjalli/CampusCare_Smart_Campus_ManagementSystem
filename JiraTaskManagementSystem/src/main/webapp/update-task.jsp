
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.jira.model.Task" %>

<%
    Task task = (Task) request.getAttribute("task");

    if (task == null) {
        response.sendRedirect("TaskListServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Task | TaskFlow</title>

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
               class="nav-item">

                <i class="bi bi-grid-1x2-fill"></i>

                <span>Dashboard</span>

            </a>


            <a href="TaskListServlet"
               class="nav-item active">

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


            <a href="LogoutServlet"
               class="nav-item">

                <i class="bi bi-box-arrow-right"></i>

                <span>Logout</span>

            </a>

        </nav>

    </aside>


    <!-- MAIN CONTENT -->

    <main class="main-content">

        <header class="topbar">

            <div>

                <div class="breadcrumb">

                    <a href="TaskListServlet">
                        Dashboard
                    </a>

                    <i class="bi bi-chevron-right"></i>

                    <span>Edit Task</span>

                </div>

                <h1>Edit Task</h1>

                <p>
                    Update the task information
                </p>

            </div>

        </header>


        <section class="form-card">

            <div class="form-card-header">

                <div class="form-header-icon">
                    <i class="bi bi-pencil"></i>
                </div>

                <div>

                    <h3>Edit Task</h3>

                    <p>
                        Update the details of this task.
                    </p>

                </div>

            </div>


            <form action="UpdateTaskServlet"
                  method="post"
                  class="task-form">


                <!-- TASK ID -->

                <input type="hidden"
                       name="id"
                       value="<%= task.getId() %>">


                <!-- TITLE -->

                <div class="form-group">

                    <label>Task Title</label>

                    <input type="text"
                           name="title"
                           class="form-control"
                           value="<%= task.getTitle() %>"
                           required>

                </div>


                <!-- DESCRIPTION -->

                <div class="form-group">

                    <label>Description</label>

                    <textarea name="description"
                              rows="5"
                              class="form-control"><%= task.getDescription() == null ? "" : task.getDescription() %></textarea>

                </div>


                <div class="row">


                    <!-- STATUS -->

                    <div class="col-md-4">

                        <div class="form-group">

                            <label>Status</label>

                            <select name="status"
                                    class="form-control">

                                <option value="TODO"
                                    <%= "TODO".equals(task.getStatus())
                                        ? "selected" : "" %>>

                                    To Do

                                </option>


                                <option value="IN_PROGRESS"
                                    <%= "IN_PROGRESS".equals(task.getStatus())
                                        ? "selected" : "" %>>

                                    In Progress

                                </option>


                                <option value="DONE"
                                    <%= "DONE".equals(task.getStatus())
                                        ? "selected" : "" %>>

                                    Done

                                </option>

                            </select>

                        </div>

                    </div>


                    <!-- PRIORITY -->

                    <div class="col-md-4">

                        <div class="form-group">

                            <label>Priority</label>

                            <select name="priority"
                                    class="form-control">

                                <option value="LOW"
                                    <%= "LOW".equals(task.getPriority())
                                        ? "selected" : "" %>>

                                    Low

                                </option>


                                <option value="MEDIUM"
                                    <%= "MEDIUM".equals(task.getPriority())
                                        ? "selected" : "" %>>

                                    Medium

                                </option>


                                <option value="HIGH"
                                    <%= "HIGH".equals(task.getPriority())
                                        ? "selected" : "" %>>

                                    High

                                </option>

                            </select>

                        </div>

                    </div>


                    <!-- DUE DATE -->

                    <div class="col-md-4">

                        <div class="form-group">

                            <label>Due Date</label>

                            <input type="date"
                                   name="due_date"
                                   class="form-control"
                                   value="<%= task.getDueDate() == null
                                       ? "" : task.getDueDate() %>">

                        </div>

                    </div>

                </div>


                <!-- BUTTONS -->

                <div class="form-actions">

                    <a href="TaskListServlet"
                       class="cancel-btn">

                        Cancel

                    </a>


                    <button type="submit"
                            class="primary-btn form-submit">

                        <i class="bi bi-check-lg"></i>

                        Save Changes

                    </button>

                </div>


            </form>

        </section>

    </main>

</div>

</body>

</html>
