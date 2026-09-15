package com.campuscare.model;

public class Faculty {
    private int facultyId, userId;
    private String name, email, employeeId, department, designation, phone;
    public int getFacultyId(){return facultyId;} public void setFacultyId(int v){facultyId=v;}
    public int getUserId(){return userId;} public void setUserId(int v){userId=v;}
    public String getName(){return name;} public void setName(String v){name=v;}
    public String getEmail(){return email;} public void setEmail(String v){email=v;}
    public String getEmployeeId(){return employeeId;} public void setEmployeeId(String v){employeeId=v;}
    public String getDepartment(){return department;} public void setDepartment(String v){department=v;}
    public String getDesignation(){return designation;} public void setDesignation(String v){designation=v;}
    public String getPhone(){return phone;} public void setPhone(String v){phone=v;}
}
