package com.campuscare.controller;

import com.campuscare.dao.FeedbackDAO;
import com.campuscare.dao.StudentDAO;
import com.campuscare.model.Student;
import com.campuscare.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/feedback")
public class FeedbackServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final FeedbackDAO feedbackDAO = new FeedbackDAO();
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

        request.setAttribute("feedback", feedbackFor(u));
        request.getRequestDispatcher("/feedback.jsp").forward(request, response);
    }

    private java.util.List<com.campuscare.model.Feedback> feedbackFor(User u) {
        if ("STUDENT".equalsIgnoreCase(u.getRole())) {
            Student s = studentDAO.getByUserId(u.getUserId());
            return s == null ? java.util.Collections.emptyList() : feedbackDAO.getByStudent(s.getStudentId());
        }
        return feedbackDAO.getAll();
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

        if (!"STUDENT".equalsIgnoreCase(u.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only students can submit feedback.");
            return;
        }

        try {
            String ratingText = request.getParameter("rating");
            String comments = request.getParameter("comments");

            int rating = Integer.parseInt(ratingText);

            if (rating < 1 || rating > 5 || comments == null || comments.trim().isEmpty()) {
                request.setAttribute("error", "Please select a rating and enter comments.");
                request.setAttribute("feedback", feedbackFor(u));
                request.getRequestDispatcher("/feedback.jsp").forward(request, response);
                return;
            }

            Student s = studentDAO.getByUserId(u.getUserId());

            if (s == null) {
                request.setAttribute("error", "Your student profile is not linked to this account.");
                request.setAttribute("feedback", feedbackFor(u));
                request.getRequestDispatcher("/feedback.jsp").forward(request, response);
                return;
            }

            boolean saved = feedbackDAO.add(s.getStudentId(), rating, comments.trim());

            if (!saved) {
                request.setAttribute("error", "Feedback could not be saved. Check the database connection and feedback table.");
                request.setAttribute("feedback", feedbackFor(u));
                request.getRequestDispatcher("/feedback.jsp").forward(request, response);
                return;
            }

            response.sendRedirect(request.getContextPath() + "/feedback");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid rating.");
            request.setAttribute("feedback", feedbackFor(u));
            request.getRequestDispatcher("/feedback.jsp").forward(request, response);
        }
    }
}
