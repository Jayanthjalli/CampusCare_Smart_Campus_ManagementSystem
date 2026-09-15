package com.campuscare.controller;

import com.campuscare.dao.NoticeDAO;
import com.campuscare.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/notices")
public class NoticeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private final NoticeDAO noticeDAO = new NoticeDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("notices", noticeDAO.getAll());
        request.getRequestDispatcher("/notices.jsp").forward(request, response);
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

        if (!"ADMIN".equalsIgnoreCase(u.getRole())
                && !"FACULTY".equalsIgnoreCase(u.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only faculty or administrators can publish notices.");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");

        if (title == null || title.trim().isEmpty()
                || description == null || description.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/notices");
            return;
        }

        noticeDAO.add(title.trim(), description.trim(), u.getUserId());
        response.sendRedirect(request.getContextPath() + "/notices");
    }
}
