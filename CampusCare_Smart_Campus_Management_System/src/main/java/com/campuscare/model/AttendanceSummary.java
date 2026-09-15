package com.campuscare.model;
public class AttendanceSummary {
 private int courseId,totalClasses,present; private String courseCode,courseName;
 public int getCourseId(){return courseId;} public void setCourseId(int v){courseId=v;}
 public int getTotalClasses(){return totalClasses;} public void setTotalClasses(int v){totalClasses=v;}
 public int getPresent(){return present;} public void setPresent(int v){present=v;}
 public String getCourseCode(){return courseCode;} public void setCourseCode(String v){courseCode=v;}
 public String getCourseName(){return courseName;} public void setCourseName(String v){courseName=v;}
 public double getPercentage(){return totalClasses==0?0.0:(present*100.0/totalClasses);}
}
