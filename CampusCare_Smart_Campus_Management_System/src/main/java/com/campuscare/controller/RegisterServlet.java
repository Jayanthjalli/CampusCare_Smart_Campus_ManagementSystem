package com.campuscare.controller;

import com.campuscare.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String roll = request.getParameter("rollNumber");
        String course = request.getParameter("course");
        String department = request.getParameter("department");
        String semesterText = request.getParameter("semester");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        try {
            int semester = Integer.parseInt(semesterText);

            if (name == null || name.trim().isEmpty()
                    || email == null || email.trim().isEmpty()
                    || password == null || password.isEmpty()
                    || roll == null || roll.trim().isEmpty()) {

                request.setAttribute("error", "Please fill all required registration fields.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
                return;
            }

            boolean ok = new UserDAO().registerStudent(
                    name.trim(),
                    email.trim(),
                    password,
                    roll.trim(),
                    course == null ? "" : course.trim(),
                    department == null ? "" : department.trim(),
                    semester,
                    phone == null ? "" : phone.trim(),
                    address == null ? "" : address.trim()
            );

            if (ok) {
                response.sendRedirect(request.getContextPath() + "/login.jsp?registered=1");
            } else {
                request.setAttribute("error", "Registration failed. Email or roll number may already exist.");
                request.getRequestDispatcher("/register.jsp").forward(request, response);
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Semester must be a valid number.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
