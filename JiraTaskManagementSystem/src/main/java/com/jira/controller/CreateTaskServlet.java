package com.jira.controller;

import com.jira.dao.TaskDAO;
import com.jira.model.Task;
import com.jira.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/CreateTaskServlet")
public class CreateTaskServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = getLoggedInUser(request, response);
        if (user == null) return;

        Task task = new Task();
        task.setTitle(request.getParameter("title"));
        task.setDescription(request.getParameter("description"));
        task.setStatus(request.getParameter("status"));
        task.setPriority(request.getParameter("priority"));
        task.setDueDate(toDate(request.getParameter("due_date")));
        task.setUserId(user.getId());

        taskDAO.createTask(task);
        response.sendRedirect("TaskListServlet");
    }

    private Date toDate(String value) {
        return value == null || value.isBlank() ? null : Date.valueOf(value);
    }

    private User getLoggedInUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("loginUser.jsp");
            return null;
        }
        return (User) session.getAttribute("user");
    }
}
