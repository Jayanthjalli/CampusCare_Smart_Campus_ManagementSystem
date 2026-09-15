package com.campuscare.dao;

import com.campuscare.model.User;
import com.campuscare.util.DBConnection;

import java.sql.*;

public class UserDAO {

    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email=? AND password=? AND status='ACTIVE'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getInt("user_id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("password"),
                        rs.getString("role"),
                        rs.getString("status")
                    );
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean registerStudent(
            String name, String email, String password, String roll,
            String course, String department, int semester,
            String phone, String address) {

        String userSql = "INSERT INTO users(name,email,password,role) VALUES(?,?,?,'STUDENT')";
        String studentSql = "INSERT INTO students(user_id,roll_number,course,department,semester,phone,address) VALUES(?,?,?,?,?,?,?)";

        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            int userId;

            try (PreparedStatement ps = con.prepareStatement(userSql, Statement.RETURN_GENERATED_KEYS)) {
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.executeUpdate();

                try (ResultSet keys = ps.getGeneratedKeys()) {
                    if (!keys.next()) {
                        throw new SQLException("Could not obtain generated user ID.");
                    }
                    userId = keys.getInt(1);
                }
            }

            try (PreparedStatement ps = con.prepareStatement(studentSql)) {
                ps.setInt(1, userId);
                ps.setString(2, roll);
                ps.setString(3, course);
                ps.setString(4, department);
                ps.setInt(5, semester);
                ps.setString(6, phone);
                ps.setString(7, address);
                ps.executeUpdate();
            }

            con.commit();
            return true;

        } catch (Exception e) {
            try {
                if (con != null) {
                    con.rollback();
                }
            } catch (Exception ignored) {
            }

            e.printStackTrace();
            return false;

        } finally {
            try {
                if (con != null) {
                    con.close();
                }
            } catch (Exception ignored) {
            }
        }
    }
}
