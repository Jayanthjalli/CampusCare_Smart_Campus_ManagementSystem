package com.campuscare.dao;

import com.campuscare.model.Notice;
import com.campuscare.util.DBConnection;
import java.sql.*;
import java.util.*;

public class NoticeDAO {
    public List<Notice> getAll(){
        List<Notice> list=new ArrayList<>();
        String sql="SELECT * FROM notices ORDER BY created_at DESC";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql);ResultSet r=p.executeQuery()){
            while(r.next()){Notice n=new Notice();n.setNoticeId(r.getInt("notice_id"));n.setTitle(r.getString("title"));
            n.setDescription(r.getString("description"));n.setPostedBy(r.getInt("posted_by"));n.setCreatedAt(r.getString("created_at"));list.add(n);}
        }catch(Exception e){e.printStackTrace();}return list;
    }
    public boolean add(String title,String description,int postedBy){
        String sql="INSERT INTO notices(title,description,posted_by) VALUES(?,?,?)";
        try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){p.setString(1,title);p.setString(2,description);p.setInt(3,postedBy);return p.executeUpdate()>0;}
        catch(Exception e){e.printStackTrace();return false;}
    }
}
