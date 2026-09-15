package com.jira.controller;

import com.jira.dao.UserDAO;
import com.jira.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/RegisterUserServlet")
public class RegisterUserServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        User user = new User(name, email, password, role);

        if (userDAO.registerUser(user)) {
            response.sendRedirect("loginUser.jsp?message=Registration successful");
        } else {
            response.sendRedirect("registerUser.jsp?error=Registration failed. Email may already exist.");
        }
    }
}
