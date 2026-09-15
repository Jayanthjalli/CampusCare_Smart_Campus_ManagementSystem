package com.campuscare.model;

public class Complaint {
    private int complaintId, studentId;
    private String studentName, subject, description, status, createdAt;
    public int getComplaintId(){return complaintId;} public void setComplaintId(int v){complaintId=v;}
    public int getStudentId(){return studentId;} public void setStudentId(int v){studentId=v;}
    public String getStudentName(){return studentName;} public void setStudentName(String v){studentName=v;}
    public String getSubject(){return subject;} public void setSubject(String v){subject=v;}
    public String getDescription(){return description;} public void setDescription(String v){description=v;}
    public String getStatus(){return status;} public void setStatus(String v){status=v;}
    public String getCreatedAt(){return createdAt;} public void setCreatedAt(String v){createdAt=v;}
}
