package com.jira.controller;

import com.jira.dao.TaskDAO;
import com.jira.model.Task;
import com.jira.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/UpdateTaskServlet")
public class UpdateTaskServlet extends HttpServlet {

    private final TaskDAO taskDAO = new TaskDAO();

    // Open Edit page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = getLoggedInUser(request, response);

        if (user == null) {
            return;
        }

        String idParameter = request.getParameter("id");

        if (idParameter == null || idParameter.isBlank()) {
            response.sendRedirect("TaskListServlet");
            return;
        }

        try {
            int id = Integer.parseInt(idParameter);

            Task task = taskDAO.getTaskById(id, user.getId());

            if (task == null) {
                response.sendRedirect("TaskListServlet");
                return;
            }

            request.setAttribute("task", task);

            request.getRequestDispatcher("update-task.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect("TaskListServlet");
        }
    }


    // Save updated task
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = getLoggedInUser(request, response);

        if (user == null) {
            return;
        }

        try {
            String idParameter = request.getParameter("id");

            if (idParameter == null || idParameter.isBlank()) {
                response.sendRedirect("TaskListServlet");
                return;
            }

            int id = Integer.parseInt(idParameter);

            Task task = new Task();

            task.setId(id);
            task.setTitle(request.getParameter("title"));
            task.setDescription(request.getParameter("description"));
            task.setStatus(request.getParameter("status"));
            task.setPriority(request.getParameter("priority"));

            // IMPORTANT:
            // JSP uses name="due_date"
            task.setDueDate(toDate(request.getParameter("due_date")));

            task.setUserId(user.getId());

            boolean updated = taskDAO.updateTask(task);

            if (updated) {
                response.sendRedirect("TaskListServlet");
            } else {
                response.sendRedirect("UpdateTaskServlet?id=" + id);
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("TaskListServlet");
        }
    }


    private Date toDate(String value) {

        if (value == null || value.isBlank()) {
            return null;
        }

        return Date.valueOf(value);
    }


    private User getLoggedInUser(HttpServletRequest request,
                                 HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {

            response.sendRedirect("loginUser.jsp");

            return null;
        }

        return (User) session.getAttribute("user");
    }
}
