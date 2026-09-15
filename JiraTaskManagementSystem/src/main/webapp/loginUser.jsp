<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login | Jira Task Management</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet" href="css/style.css">
</head>

<body class="auth-page">

<div class="auth-container">

    <div class="auth-brand-section">

        <div class="brand-logo">
            <i class="bi bi-kanban-fill"></i>
        </div>

        <h1>TaskFlow</h1>

        <p>
            Manage your projects, tasks and team
            with a simple Jira-style workspace.
        </p>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Organize your team tasks</span>
        </div>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Track task progress</span>
        </div>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Manage priorities and deadlines</span>
        </div>

    </div>


    <div class="auth-form-section">

        <div class="auth-form">

            <div class="mobile-brand">
                <i class="bi bi-kanban-fill"></i>
                <span>TaskFlow</span>
            </div>

            <h2>Welcome back</h2>

            <p class="auth-subtitle">
                Login to continue to your workspace
            </p>

            <form action="LoginUserServlet" method="post">

                <div class="form-group">

                    <label>Email</label>

                    <div class="input-wrapper">
                        <i class="bi bi-envelope"></i>

                        <input type="email"
                               name="email"
                               placeholder="Enter your email"
                               required>
                    </div>

                </div>


                <div class="form-group">

                    <label>Password</label>

                    <div class="input-wrapper">
                        <i class="bi bi-lock"></i>

                        <input type="password"
                               name="password"
                               placeholder="Enter your password"
                               required>
                    </div>

                </div>


                <button type="submit" class="primary-btn">

                    <span>Login</span>

                    <i class="bi bi-arrow-right"></i>

                </button>

            </form>


            <div class="auth-divider">
                <span>New to TaskFlow?</span>
            </div>


            <a href="registerUser.jsp"
               class="secondary-btn">

                Create an account

            </a>

        </div>

    </div>

</div>

</body>
</html>