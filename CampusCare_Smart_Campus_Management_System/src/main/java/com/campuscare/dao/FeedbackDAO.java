package com.campuscare.dao;

import com.campuscare.model.Feedback;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class FeedbackDAO {
    public boolean add(int studentId,int rating,String comments){
        String sql="INSERT INTO feedback(student_id,rating,comments) VALUES(?,?,?)";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){p.setInt(1,studentId);p.setInt(2,rating);p.setString(3,comments);return p.executeUpdate()>0;}
        catch(Exception e){e.printStackTrace();return false;}
    }
    public List<Feedback> getByStudent(int studentId) {
        List<Feedback> list = new ArrayList<>();
        String sql = "SELECT f.*,u.name student_name FROM feedback f " +
                     "JOIN students s ON f.student_id=s.student_id " +
                     "JOIN users u ON s.user_id=u.user_id " +
                     "WHERE f.student_id=? ORDER BY f.created_at DESC";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement p = c.prepareStatement(sql)) {
            p.setInt(1, studentId);
            try (ResultSet r = p.executeQuery()) {
                while (r.next()) {
                    Feedback x = new Feedback();
                    x.setFeedbackId(r.getInt("feedback_id"));
                    x.setStudentId(r.getInt("student_id"));
                    x.setStudentName(r.getString("student_name"));
                    x.setRating(r.getInt("rating"));
                    x.setComments(r.getString("comments"));
                    x.setCreatedAt(r.getString("created_at"));
                    list.add(x);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Feedback> getAll(){
        List<Feedback> list=new ArrayList<>();
        String sql="SELECT f.*,u.name student_name FROM feedback f JOIN students s ON f.student_id=s.student_id JOIN users u ON s.user_id=u.user_id ORDER BY f.created_at DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next()){Feedback x=new Feedback();x.setFeedbackId(r.getInt("feedback_id"));x.setStudentId(r.getInt("student_id"));x.setStudentName(r.getString("student_name"));
            x.setRating(r.getInt("rating"));x.setComments(r.getString("comments"));x.setCreatedAt(r.getString("created_at"));list.add(x);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
}
