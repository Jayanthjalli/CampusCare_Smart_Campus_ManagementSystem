package com.campuscare.model;

public class Course {
    private int courseId, departmentId, credits;
    private String courseCode, courseName, departmentName;
    public int getCourseId(){return courseId;} public void setCourseId(int v){courseId=v;}
    public int getDepartmentId(){return departmentId;} public void setDepartmentId(int v){departmentId=v;}
    public int getCredits(){return credits;} public void setCredits(int v){credits=v;}
    public String getCourseCode(){return courseCode;} public void setCourseCode(String v){courseCode=v;}
    public String getCourseName(){return courseName;} public void setCourseName(String v){courseName=v;}
    public String getDepartmentName(){return departmentName;} public void setDepartmentName(String v){departmentName=v;}
}
