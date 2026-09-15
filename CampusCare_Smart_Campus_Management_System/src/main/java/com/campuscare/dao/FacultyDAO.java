package com.campuscare.dao;

import com.campuscare.model.Faculty;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class FacultyDAO {
    public List<Faculty> getAll(){
        List<Faculty> list=new ArrayList<>();
        String sql="SELECT f.*,u.name,u.email FROM faculty f JOIN users u ON f.user_id=u.user_id ORDER BY f.faculty_id DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next()){Faculty f=new Faculty();f.setFacultyId(r.getInt("faculty_id"));f.setUserId(r.getInt("user_id"));
            f.setName(r.getString("name"));f.setEmail(r.getString("email"));f.setEmployeeId(r.getString("employee_id"));
            f.setDepartment(r.getString("department"));f.setDesignation(r.getString("designation"));f.setPhone(r.getString("phone"));list.add(f);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
}
