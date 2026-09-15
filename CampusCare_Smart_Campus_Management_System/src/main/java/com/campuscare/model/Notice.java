package com.campuscare.model;

public class Notice {
    private int noticeId, postedBy;
    private String title, description, createdAt;
    public int getNoticeId(){return noticeId;} public void setNoticeId(int v){noticeId=v;}
    public int getPostedBy(){return postedBy;} public void setPostedBy(int v){postedBy=v;}
    public String getTitle(){return title;} public void setTitle(String v){title=v;}
    public String getDescription(){return description;} public void setDescription(String v){description=v;}
    public String getCreatedAt(){return createdAt;} public void setCreatedAt(String v){createdAt=v;}
}
