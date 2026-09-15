package com.jira.controller;

import com.jira.dao.TaskDAO;
import com.jira.model.Task;
import com.jira.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/TaskListServlet")
public class TaskListServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("loginUser.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<Task> tasks = taskDAO.getAllTasks(user.getId());

        request.setAttribute("tasks", tasks);
        request.getRequestDispatcher("task-home.jsp").forward(request, response);
    }
}
