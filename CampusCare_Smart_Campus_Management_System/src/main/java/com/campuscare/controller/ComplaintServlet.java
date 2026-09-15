package com.campuscare.controller;

import com.campuscare.dao.ComplaintDAO;
import com.campuscare.dao.StudentDAO;
import com.campuscare.model.Student;
import com.campuscare.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/complaints")
public class ComplaintServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final ComplaintDAO complaintDAO = new ComplaintDAO();
    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User u = session == null ? null : (User) session.getAttribute("user");

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if ("ADMIN".equalsIgnoreCase(u.getRole())) {
            request.setAttribute("complaints", complaintDAO.getAll());
        } else if ("STUDENT".equalsIgnoreCase(u.getRole())) {
            Student s = studentDAO.getByUserId(u.getUserId());

            if (s == null) {
                request.setAttribute("complaints", java.util.Collections.emptyList());
                request.setAttribute("error", "Your student profile is not linked to this account.");
            } else {
                request.setAttribute("complaints", complaintDAO.getByStudent(s.getStudentId()));
            }
        } else {
            request.setAttribute("complaints", java.util.Collections.emptyList());
        }

        request.getRequestDispatcher("/complaints.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);
        User u = session == null ? null : (User) session.getAttribute("user");

        if (u == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        if ("update".equalsIgnoreCase(request.getParameter("action"))) {
            if (!"ADMIN".equalsIgnoreCase(u.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only administrators can update complaint status.");
                return;
            }

            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String status = request.getParameter("status");

                if ("PENDING".equalsIgnoreCase(status)
                        || "IN_PROGRESS".equalsIgnoreCase(status)
                        || "RESOLVED".equalsIgnoreCase(status)) {
                    complaintDAO.updateStatus(id, status.toUpperCase());
                }
            } catch (NumberFormatException ignored) {
                // Invalid request; return to the complaints page.
            }
        } else {
            if (!"STUDENT".equalsIgnoreCase(u.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only students can submit complaints.");
                return;
            }

            Student s = studentDAO.getByUserId(u.getUserId());

            if (s == null) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Student profile not found.");
                return;
            }

            String subject = request.getParameter("subject");
            String description = request.getParameter("description");

            if (subject != null && !subject.trim().isEmpty()
                    && description != null && !description.trim().isEmpty()) {
                complaintDAO.add(s.getStudentId(), subject.trim(), description.trim());
            }
        }

        response.sendRedirect(request.getContextPath() + "/complaints");
    }
}
