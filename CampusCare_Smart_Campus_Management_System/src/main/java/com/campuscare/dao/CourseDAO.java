package com.campuscare.dao;

import com.campuscare.model.Course;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class CourseDAO {
    public List<Course> getAll(){
        List<Course> list=new ArrayList<>();
        String sql="SELECT c.*,d.department_name FROM courses c LEFT JOIN departments d ON c.department_id=d.department_id ORDER BY c.course_id DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next()){Course x=new Course();x.setCourseId(r.getInt("course_id"));x.setCourseCode(r.getString("course_code"));
            x.setCourseName(r.getString("course_name"));x.setDepartmentId(r.getInt("department_id"));x.setDepartmentName(r.getString("department_name"));x.setCredits(r.getInt("credits"));list.add(x);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
    public boolean add(String courseCode, String courseName, int departmentId, int credits) {
        String sql = "INSERT INTO courses(course_code,course_name,department_id,credits) VALUES(?,?,?,?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement p = c.prepareStatement(sql)) {
            p.setString(1, courseCode);
            p.setString(2, courseName);
            p.setInt(3, departmentId);
            p.setInt(4, credits);
            return p.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

}

