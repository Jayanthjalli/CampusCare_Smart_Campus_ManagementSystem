package com.campuscare.dao;
import com.campuscare.model.Department;
import com.campuscare.util.DBConnection;
import java.sql.*; import java.util.*;
public class DepartmentDAO {
 public List<Department> getAll(){List<Department> list=new ArrayList<>();String sql="SELECT department_id,department_name FROM departments ORDER BY department_name";
 try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){while(r.next()){Department d=new Department();d.setDepartmentId(r.getInt(1));d.setDepartmentName(r.getString(2));list.add(d);}}catch(Exception e){e.printStackTrace();}return list;}
}
