package com.campuscare.controller;

import com.campuscare.dao.FacultyDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/faculty")
public class FacultyServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("faculty", new FacultyDAO().getAll());
        request.getRequestDispatcher("/admin/faculty.jsp").forward(request, response);
    }
}
