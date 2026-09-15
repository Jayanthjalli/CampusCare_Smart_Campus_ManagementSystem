package com.campuscare.dao;

import com.campuscare.model.Complaint;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class ComplaintDAO {
    public boolean add(int studentId,String subject,String description){
        String sql="INSERT INTO complaints(student_id,subject,description) VALUES(?,?,?)";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){p.setInt(1,studentId);p.setString(2,subject);p.setString(3,description);return p.executeUpdate()>0;}
        catch(Exception e){e.printStackTrace();return false;}
    }
    public List<Complaint> getAll(){
        List<Complaint> list=new ArrayList<>();
        String sql="SELECT c.*,u.name student_name FROM complaints c JOIN students s ON c.student_id=s.student_id JOIN users u ON s.user_id=u.user_id ORDER BY c.created_at DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next()){Complaint x=new Complaint();x.setComplaintId(r.getInt("complaint_id"));x.setStudentId(r.getInt("student_id"));
            x.setStudentName(r.getString("student_name"));x.setSubject(r.getString("subject"));x.setDescription(r.getString("description"));
            x.setStatus(r.getString("status"));x.setCreatedAt(r.getString("created_at"));list.add(x);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
    public List<Complaint> getByStudent(int studentId){
        List<Complaint> list=new ArrayList<>();
        String sql="SELECT * FROM complaints WHERE student_id=? ORDER BY created_at DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){p.setInt(1,studentId);ResultSet r=p.executeQuery();
            while(r.next()){Complaint x=new Complaint();x.setComplaintId(r.getInt("complaint_id"));x.setStudentId(studentId);x.setSubject(r.getString("subject"));x.setDescription(r.getString("description"));x.setStatus(r.getString("status"));x.setCreatedAt(r.getString("created_at"));list.add(x);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
    public boolean updateStatus(int id,String status){
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("UPDATE complaints SET status=? WHERE complaint_id=?")){
            p.setString(1,status);p.setInt(2,id);return p.executeUpdate()>0;
        }catch(Exception e){e.printStackTrace();return false;}
    }
}
