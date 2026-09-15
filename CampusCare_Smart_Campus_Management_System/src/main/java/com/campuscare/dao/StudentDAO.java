package com.campuscare.dao;

import com.campuscare.model.Student;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class StudentDAO {
    public List<Student> getAllStudents(){
        List<Student> list=new ArrayList<>();
        String sql="SELECT s.*,u.name,u.email,u.status FROM students s JOIN users u ON s.user_id=u.user_id ORDER BY s.student_id DESC";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql); ResultSet r=p.executeQuery()){
            while(r.next()) list.add(map(r));
        }catch(Exception e){e.printStackTrace();}
        return list;
    }
    public List<Student> search(String key){
        List<Student> list=new ArrayList<>();
        String sql="SELECT s.*,u.name,u.email,u.status FROM students s JOIN users u ON s.user_id=u.user_id WHERE u.name LIKE ? OR s.roll_number LIKE ? OR s.course LIKE ? ORDER BY s.student_id DESC";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql)){
            String k="%"+key+"%"; p.setString(1,k);p.setString(2,k);p.setString(3,k);
            try(ResultSet r=p.executeQuery()){while(r.next()) list.add(map(r));}
        }catch(Exception e){e.printStackTrace();}
        return list;
    }
    public boolean deactivate(int id){ return setStatus(id,"INACTIVE"); }
    public boolean activate(int id){ return setStatus(id,"ACTIVE"); }
    private boolean setStatus(int id,String status){
        String sql="UPDATE users u JOIN students s ON u.user_id=s.user_id SET u.status=? WHERE s.student_id=?";
        try(Connection c=DBConnection.getConnection(); PreparedStatement p=c.prepareStatement(sql)){p.setString(1,status);p.setInt(2,id);return p.executeUpdate()>0;}
        catch(Exception e){e.printStackTrace();return false;}
    }
    public boolean delete(int id){
        String find="SELECT user_id FROM students WHERE student_id=?";
        try(Connection c=DBConnection.getConnection()){
            c.setAutoCommit(false);
            try(Statement st=c.createStatement()){ st.executeUpdate("CREATE TABLE IF NOT EXISTS attendance_records (attendance_id INT AUTO_INCREMENT PRIMARY KEY, student_id INT NOT NULL, course_id INT NOT NULL, class_date DATE NOT NULL, present BOOLEAN NOT NULL DEFAULT FALSE, UNIQUE KEY uq_attendance (student_id,course_id,class_date))"); }
            int userId;
            try(PreparedStatement p=c.prepareStatement(find)){p.setInt(1,id);try(ResultSet r=p.executeQuery()){if(!r.next()){c.rollback();return false;}userId=r.getInt(1);}}
            // Remove dependent records first so deletion works even without ON DELETE CASCADE.
            String[] deletes={"DELETE FROM attendance_records WHERE student_id=?","DELETE FROM attendance WHERE student_id=?","DELETE FROM complaints WHERE student_id=?","DELETE FROM feedback WHERE student_id=?","DELETE FROM students WHERE student_id=?","DELETE FROM users WHERE user_id=?"};
            for(int i=0;i<deletes.length;i++){try(PreparedStatement p=c.prepareStatement(deletes[i])){p.setInt(1,(i==4?id:userId));p.executeUpdate();}}
            c.commit(); return true;
        }catch(Exception e){e.printStackTrace();return false;}
    }
    public Student getByUserId(int userId){
        String sql="SELECT s.*,u.name,u.email,u.status FROM students s JOIN users u ON s.user_id=u.user_id WHERE s.user_id=?";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){p.setInt(1,userId);try(ResultSet r=p.executeQuery()){if(r.next())return map(r);}}
        catch(Exception e){e.printStackTrace();} return null;
    }
    private Student map(ResultSet r)throws Exception{
        Student s=new Student();s.setStudentId(r.getInt("student_id"));s.setUserId(r.getInt("user_id"));
        s.setName(r.getString("name"));s.setEmail(r.getString("email"));s.setRollNumber(r.getString("roll_number"));
        s.setCourse(r.getString("course"));s.setDepartment(r.getString("department"));s.setSemester(r.getInt("semester"));
        s.setPhone(r.getString("phone"));s.setAddress(r.getString("address"));s.setStatus(r.getString("status"));return s;
    }
}
