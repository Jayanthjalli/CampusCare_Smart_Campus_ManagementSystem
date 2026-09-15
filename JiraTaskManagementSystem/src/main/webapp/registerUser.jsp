<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Create Account | TaskFlow</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet"
      href="css/style.css">

</head>

<body class="auth-page">

<div class="auth-container">

    <div class="auth-brand-section">

        <div class="brand-logo">
            <i class="bi bi-kanban-fill"></i>
        </div>

        <h1>Join TaskFlow</h1>

        <p>
            Create your account and start
            managing your projects efficiently.
        </p>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Simple task management</span>
        </div>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Team collaboration</span>
        </div>

        <div class="auth-feature">
            <i class="bi bi-check-circle-fill"></i>
            <span>Project progress tracking</span>
        </div>

    </div>


    <div class="auth-form-section">

        <div class="auth-form">

            <div class="mobile-brand">

                <i class="bi bi-kanban-fill"></i>

                <span>TaskFlow</span>

            </div>


            <h2>Create account</h2>

            <p class="auth-subtitle">
                Get started with your task workspace
            </p>


            <form action="RegisterUserServlet"
                  method="post">


                <div class="form-group">

                    <label>Full Name</label>

                    <div class="input-wrapper">

                        <i class="bi bi-person"></i>

                        <input type="text"
                               name="name"
                               placeholder="Enter your name"
                               required>

                    </div>

                </div>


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
                               placeholder="Create a password"
                               required>

                    </div>

                </div>


                <div class="form-group">

                    <label>Role</label>

                    <div class="input-wrapper select-wrapper">

                        <i class="bi bi-people"></i>

                        <select name="role" required>

                            <option value="">
                                Select your role
                            </option>

                            <option value="SCRUM_MASTER">
                                Scrum Master
                            </option>

                            <option value="PRODUCT_OWNER">
                                Product Owner
                            </option>

                            <option value="DEVELOPER">
                                Developer
                            </option>

                            <option value="TESTER">
                                Tester
                            </option>

                        </select>

                    </div>

                </div>


                <button type="submit"
                        class="primary-btn">

                    <span>Create Account</span>

                    <i class="bi bi-arrow-right"></i>

                </button>

            </form>


            <div class="auth-divider">
                <span>Already have an account?</span>
            </div>


            <a href="loginUser.jsp"
               class="secondary-btn">

                Back to Login

            </a>

        </div>

    </div>

</div>

</body>
</html>