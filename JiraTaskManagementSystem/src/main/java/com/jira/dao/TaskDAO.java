package com.jira.dao;

import com.jira.model.Task;
import com.jira.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class TaskDAO {

    public boolean createTask(Task task) {
        String sql = "INSERT INTO tasks(title, description, status, priority, due_date, user_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, task.getTitle());
            ps.setString(2, task.getDescription());
            ps.setString(3, task.getStatus());
            ps.setString(4, task.getPriority());
            if (task.getDueDate() == null) {
                ps.setNull(5, java.sql.Types.DATE);
            } else {
                ps.setDate(5, task.getDueDate());
            }
            ps.setInt(6, task.getUserId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("createTask: " + e.getMessage());
            return false;
        }
    }

    public List<Task> getAllTasks(int userId) {
        List<Task> tasks = new ArrayList<>();

        String sql = "SELECT id, title, description, status, priority, due_date, user_id " +
                     "FROM tasks WHERE user_id = ? ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    tasks.add(mapTask(rs));
                }
            }
        } catch (Exception e) {
            System.out.println("getAllTasks: " + e.getMessage());
        }

        return tasks;
    }

    public Task getTaskById(int id, int userId) {
        String sql = "SELECT id, title, description, status, priority, due_date, user_id " +
                     "FROM tasks WHERE id = ? AND user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setInt(2, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapTask(rs);
                }
            }
        } catch (Exception e) {
            System.out.println("getTaskById: " + e.getMessage());
        }

        return null;
    }

    public boolean updateTask(Task task) {
        String sql = "UPDATE tasks SET title = ?, description = ?, status = ?, " +
                     "priority = ?, due_date = ? WHERE id = ? AND user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, task.getTitle());
            ps.setString(2, task.getDescription());
            ps.setString(3, task.getStatus());
            ps.setString(4, task.getPriority());
            if (task.getDueDate() == null) {
                ps.setNull(5, java.sql.Types.DATE);
            } else {
                ps.setDate(5, task.getDueDate());
            }
            ps.setInt(6, task.getId());
            ps.setInt(7, task.getUserId());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("updateTask: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteTaskById(int id, int userId) {
        String sql = "DELETE FROM tasks WHERE id = ? AND user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.out.println("deleteTaskById: " + e.getMessage());
            return false;
        }
    }

    private Task mapTask(ResultSet rs) throws Exception {
        return new Task(
                rs.getInt("id"),
                rs.getString("title"),
                rs.getString("description"),
                rs.getString("status"),
                rs.getString("priority"),
                rs.getDate("due_date"),
                rs.getInt("user_id")
        );
    }
}
