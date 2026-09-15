package com.campuscare.model;

public class Student {
    private int studentId, userId, semester;
    private String name, email, rollNumber, course, department, phone, address, status;
    public int getStudentId(){return studentId;} public void setStudentId(int v){studentId=v;}
    public int getUserId(){return userId;} public void setUserId(int v){userId=v;}
    public int getSemester(){return semester;} public void setSemester(int v){semester=v;}
    public String getName(){return name;} public void setName(String v){name=v;}
    public String getEmail(){return email;} public void setEmail(String v){email=v;}
    public String getRollNumber(){return rollNumber;} public void setRollNumber(String v){rollNumber=v;}
    public String getCourse(){return course;} public void setCourse(String v){course=v;}
    public String getDepartment(){return department;} public void setDepartment(String v){department=v;}
    public String getPhone(){return phone;} public void setPhone(String v){phone=v;}
    public String getAddress(){return address;} public void setAddress(String v){address=v;}
    public String getStatus(){return status;} public void setStatus(String v){status=v;}
}
