package com.jira.controller;

import com.jira.dao.TaskDAO;
import com.jira.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/DeleteTaskServlet")
public class DeleteTaskServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("loginUser.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        int id = Integer.parseInt(request.getParameter("id"));

        taskDAO.deleteTaskById(id, user.getId());
        response.sendRedirect("TaskListServlet");
    }
}
