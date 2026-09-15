<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.jira.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("loginUser.jsp");
        return;
    }
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Create Task | TaskFlow</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet"
      href="css/style.css">

</head>


<body class="dashboard-page">


<div class="app-layout">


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
               class="nav-item">

                <i class="bi bi-list-task"></i>

                <span>All Tasks</span>

            </a>


            <a href="create-task.jsp"
               class="nav-item active">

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



    <main class="main-content">


        <header class="topbar">

            <div>

                <div class="breadcrumb">

                    <a href="TaskListServlet">
                        Dashboard
                    </a>

                    <i class="bi bi-chevron-right"></i>

                    <span>Create Task</span>

                </div>

                <h1>Create Task</h1>

                <p>
                    Add a new task to your workspace
                </p>

            </div>

        </header>



        <section class="form-card">

            <div class="form-card-header">

                <div class="form-header-icon">

                    <i class="bi bi-plus-lg"></i>

                </div>

                <div>

                    <h3>Task Details</h3>

                    <p>
                        Enter the information for your new task.
                    </p>

                </div>

            </div>


            <form action="CreateTaskServlet"
                  method="post"
                  class="task-form">


                <div class="row">


                    <div class="col-md-8">

                        <div class="form-group">

                            <label>Task Title</label>

                            <input type="text"
                                   name="title"
                                   class="form-control"
                                   placeholder="Enter task title"
                                   required>

                        </div>

                    </div>


                    <div class="col-md-4">

                        <div class="form-group">

                            <label>Priority</label>

                            <select name="priority"
                                    class="form-control"
                                    required>

                                <option value="LOW">
                                    Low
                                </option>

                                <option value="MEDIUM"
                                        selected>
                                    Medium
                                </option>

                                <option value="HIGH">
                                    High
                                </option>

                            </select>

                        </div>

                    </div>


                </div>


                <div class="form-group">

                    <label>Description</label>

                    <textarea name="description"
                              rows="5"
                              class="form-control"
                              placeholder="Describe the task..."></textarea>

                </div>


                <div class="row">


                    <div class="col-md-6">

                        <div class="form-group">

                            <label>Status</label>

                            <select name="status"
                                    class="form-control"
                                    required>

                                <option value="TODO">
                                    To Do
                                </option>

                                <option value="IN_PROGRESS">
                                    In Progress
                                </option>

                                <option value="DONE">
                                    Done
                                </option>

                            </select>

                        </div>

                    </div>


                    <div class="col-md-6">

                        <div class="form-group">

                            <label>Due Date</label>

                            <input type="date"
                                   name="due_date"
                                   class="form-control">

                        </div>

                    </div>


                </div>


                <div class="form-actions">

                    <a href="TaskListServlet"
                       class="cancel-btn">

                        Cancel

                    </a>


                    <button type="submit"
                            class="primary-btn form-submit">

                        <i class="bi bi-check-lg"></i>

                        Create Task

                    </button>

                </div>


            </form>

        </section>


    </main>

</div>


</body>

</html>