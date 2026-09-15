package com.campuscare.model;

public class Feedback {
    private int feedbackId, studentId, rating;
    private String studentName, comments, createdAt;
    public int getFeedbackId(){return feedbackId;} public void setFeedbackId(int v){feedbackId=v;}
    public int getStudentId(){return studentId;} public void setStudentId(int v){studentId=v;}
    public int getRating(){return rating;} public void setRating(int v){rating=v;}
    public String getStudentName(){return studentName;} public void setStudentName(String v){studentName=v;}
    public String getComments(){return comments;} public void setComments(String v){comments=v;}
    public String getCreatedAt(){return createdAt;} public void setCreatedAt(String v){createdAt=v;}
}
